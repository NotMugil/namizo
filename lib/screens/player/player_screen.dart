// Dart SDK
import 'dart:async';

// Flutter
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Third-party packages
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project packages
import 'package:namizo/models/models.dart';
import 'package:namizo/providers/providers.dart';
import 'package:namizo/screens/player/webview_player.dart';
import 'package:namizo/services/services.dart';
import 'package:namizo/theme/theme.dart';

/// Screen wrapper for video playback handling embed iframe loading and direct stream sources.
class PlayerScreen extends ConsumerStatefulWidget {
  final int mediaId;
  final int season;
  final int episode;
  final String? mediaType;

  const PlayerScreen({
    super.key,
    required this.mediaId,
    required this.season,
    required this.episode,
    this.mediaType,
  });

  @override
  ConsumerState<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends ConsumerState<PlayerScreen> {
  // State
  StreamResult? _streamResult;
  bool _isLoading = true;
  String? _error;
  String _currentProvider = '';
  int _currentProviderIndex = 0;
  int _currentEpisode = 0;
  SeasonData? _currentSeasonData;
  bool _isDirectStream = false;
  
  bool _showControls = true;
  Timer? _controlsTimer;

  int? _lastAniListSyncedEpisode;
  int? _lastAniListWatchingEpisode;

  SearchResult? get _selectedMedia => ref.read(selectedMediaProvider);
  int get _providerCount =>
      StreamingService.getTotalProviders(media: _selectedMedia);

  // Lifecycle
  @override
  void initState() {
    super.initState();
    _currentEpisode = widget.episode;
    _initializePlayer();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _startControlsTimer();
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _controlsTimer?.cancel();
    super.dispose();
  }

  void _startControlsTimer() {
    _controlsTimer?.cancel();
    _controlsTimer = Timer(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _showControls = false;
        });
      }
    });
  }

  void _userActivityDetected() {
    if (!_showControls) {
      setState(() {
        _showControls = true;
      });
    }
    _startControlsTimer();
  }

  // Helpers
  Future<void> _initializePlayer() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      var media = ref.read(selectedMediaProvider);
      final hasMatchingSelectedMedia = media != null &&
          media.id == widget.mediaId &&
          (widget.mediaType == null || media.mediaType == widget.mediaType);

      if (!hasMatchingSelectedMedia) {
        setState(() => _currentProvider = 'Loading media details...');
        final aniListService = ref.read(aniListServiceProvider);
        final details = await aniListService.getAnimeDetailsByMalId(widget.mediaId);
        if (details != null) {
          media = SearchResult.fromJson(details);
          ref.read(selectedMediaProvider.notifier).state = media;
        } else {
          throw Exception('Anime details not found in AniList');
        }
      }

      if (media.mediaType == 'tv') {
        _fetchSeasonData();
      }

      setState(() => _currentProvider = 'Fetching stream...');

      final streamingService = ref.read(streamingServiceProvider);
      final settingsQuality = ref.read(videoQualityProvider);
      final manualQuality = ref.read(selectedQualityProvider);
      final preferredQuality =
          manualQuality ?? (settingsQuality == 'auto' ? null : settingsQuality);
      final subDubPref = ref.read(animeSubDubProvider);

      final result = await streamingService.fetchStreamUrl(
        media: media,
        season: widget.season,
        episode: _currentEpisode,
        preferredQuality: preferredQuality,
        providerIndex: _currentProviderIndex,
        subDubPreference: subDubPref,
      );

      if (result == null) {
        if (_currentProviderIndex < _providerCount - 1) {
          _currentProviderIndex++;
          setState(() => _error = 'Provider unavailable, trying next...');
          await Future.delayed(const Duration(milliseconds: 500));
          _initializePlayer();
          return;
        }
        throw Exception('Failed to get stream URL from all providers');
      }

      _streamResult = result;
      _currentProvider = result.provider;
      _isDirectStream = StreamingService.isDirectStream(
        _currentProviderIndex,
        media: media,
      );

      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _error = e.toString().replaceAll('Exception: ', '');
        });
      }
    }
  }

  Future<void> _fetchSeasonData() async {
    try {
      final seasonData = await ref.read(tvdbMetadataServiceProvider).getSeasonInfo(
            widget.mediaId,
            widget.season,
          );
      if (mounted) {
        setState(() {
          _currentSeasonData = seasonData;
        });
      }
    } catch (_) {}
  }

  bool _hasNextEpisode() {
    final media = _selectedMedia;
    if (media == null || media.mediaType != 'tv') return false;
    if (_currentSeasonData != null) {
      return _currentEpisode < _currentSeasonData!.episodes.length;
    }
    return false;
  }

  // Actions
  void _playNextEpisode() {
    if (_hasNextEpisode()) {
      setState(() {
        _currentEpisode++;
        _streamResult = null;
        _lastAniListSyncedEpisode = null;
        _lastAniListWatchingEpisode = null;
      });
      _initializePlayer();
    }
  }

  Future<void> _saveWebViewProgress(double currentTime, double duration) async {
    final media = _selectedMedia;
    if (media == null) return;

    final historyService = ref.read(watchHistoryServiceProvider);
    await historyService.updateProgress(
      tmdbId: widget.mediaId,
      mediaType: media.mediaType,
      title: media.title ?? media.name ?? 'Unknown',
      posterPath: media.posterPath,
      currentSeason: widget.season,
      currentEpisode: _currentEpisode,
      totalSeasons: 1,
      totalEpisodes: null,
      lastPosition: Duration(seconds: currentTime.toInt()),
      totalDuration: Duration(seconds: duration.toInt()),
    );
    ref.read(watchHistoryRefreshProvider.notifier).refresh();
  }

  Future<void> _markWebViewAsCompleted(double duration) async {
    final media = _selectedMedia;
    if (media == null) return;

    final historyService = ref.read(watchHistoryServiceProvider);
    await historyService.updateProgress(
      tmdbId: widget.mediaId,
      mediaType: media.mediaType,
      title: media.title ?? media.name ?? 'Unknown',
      posterPath: media.posterPath,
      currentSeason: widget.season,
      currentEpisode: _currentEpisode,
      totalSeasons: 1,
      totalEpisodes: null,
      lastPosition: Duration(seconds: duration.toInt()),
      totalDuration: Duration(seconds: duration.toInt()),
    );
    ref.read(watchHistoryRefreshProvider.notifier).refresh();
    await _syncAniListProgressIfNeeded();
  }

  Future<void> _markAniListWatchingIfNeeded() async {
    if (_lastAniListWatchingEpisode == _currentEpisode) return;
    if (!ref.read(aniListAutoSyncProvider)) return;
    if (ref.read(aniListViewerProvider).valueOrNull == null) return;

    final media = _selectedMedia;
    if (media == null) return;

    final updated = await ref
        .read(aniListServiceProvider)
        .markAsWatchingByMalId(media.id);
    if (!updated) return;

    _lastAniListWatchingEpisode = _currentEpisode;
    ref.read(aniListAccountRefreshProvider.notifier).state++;
  }

  Future<void> _syncAniListProgressIfNeeded() async {
    if (_lastAniListSyncedEpisode == _currentEpisode) return;
    if (!ref.read(aniListAutoSyncProvider)) return;
    if (ref.read(aniListViewerProvider).valueOrNull == null) return;

    final media = _selectedMedia;
    if (media == null) return;

    final synced = await ref
        .read(aniListServiceProvider)
        .updateProgressByMalId(
          malId: media.id,
          watchedEpisodes: _currentEpisode,
        );
    if (!synced) return;

    _lastAniListSyncedEpisode = _currentEpisode;
    ref.read(aniListAccountRefreshProvider.notifier).state++;
  }

  void _handlePlayerEvent(String event, double currentTime, double duration) {
    final media = _selectedMedia;
    if (media == null) return;

    switch (event) {
      case 'time':
        _markAniListWatchingIfNeeded();
        _saveWebViewProgress(currentTime, duration);
        break;
      case 'complete':
        _markWebViewAsCompleted(duration);
        if (_hasNextEpisode()) {
          _playNextEpisode();
        }
        break;
    }
  }



  @override
  Widget build(BuildContext context) {
    final media = _selectedMedia;
    final title = media?.title ?? media?.name ?? 'Video';

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) => _userActivityDetected(),
          onPointerMove: (_) => _userActivityDetected(),
          child: Stack(
            children: [
            // Video Player
            if (!_isLoading && _streamResult != null)
              Center(
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: WebViewPlayer(
                    key: ValueKey(_streamResult!.url),
                    streamUrl: _streamResult!.url,
                    title: title,
                    headers: _streamResult!.headers,
                    isM3U8: _streamResult!.isM3U8,
                    isDirect: _isDirectStream,
                    onPlayerEvent: _handlePlayerEvent,
                  ),
                ),
              ),

            // Top Bar Overlay
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: AnimatedOpacity(
                opacity: _showControls ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: IgnorePointer(
                  ignoring: !_showControls,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black87, Colors.transparent],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                media?.mediaType == 'tv'
                                    ? 'Season ${widget.season} • Episode $_currentEpisode'
                                    : 'Movie',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),



            // Loading UI
            if (_isLoading)
              Container(
                color: Colors.black,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(color: NamizoTheme.primary),
                      const SizedBox(height: 24),
                      Text(
                        _currentProvider,
                        style: const TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),

            // Error UI
            if (_error != null)
              Container(
                color: Colors.black,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, color: Colors.redAccent, size: 64),
                        const SizedBox(height: 16),
                        Text(
                          _error!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _streamResult = null;
                                });
                                _initializePlayer();
                              },
                              icon: const Icon(Icons.refresh),
                              label: const Text('Retry'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: NamizoTheme.primary,
                                foregroundColor: Colors.white,
                              ),
                            ),
                            if (_currentProviderIndex < _providerCount - 1) ...[
                              const SizedBox(width: 16),
                              OutlinedButton.icon(
                                onPressed: () {
                                  setState(() {
                                    _currentProviderIndex++;
                                    _streamResult = null;
                                  });
                                  _initializePlayer();
                                },
                                icon: const Icon(Icons.skip_next),
                                label: const Text('Next Server'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: const BorderSide(color: Colors.white54),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
   );
  }
}
