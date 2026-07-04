// Dart SDK
import 'dart:async';

// Flutter
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Third-party packages
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project packages
import 'package:namizo/models/models.dart' hide StreamSource;
import 'package:namizo/providers/providers.dart';
import 'package:namizo/di/repositories.dart';
import 'package:namizo/domain/anime/episode.dart';
import 'package:namizo/domain/player/source.dart';
import 'widgets/webview_player.dart';
import 'widgets/native_player.dart';
import 'package:namizo/theme/theme.dart';
import 'package:namizo/application/history/provider.dart';
import 'package:namizo/services/aniskip.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:namizo/utils/utils.dart';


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
  StreamSource? _streamSource;
  Duration? _startAt;
  bool _isLoading = true;
  String? _error;
  String _currentProvider = '';
  int _currentEpisode = 0;
  SeasonData? _currentSeasonData;
  Duration _currentPosition = Duration.zero;
  List<SkipTime> _skipTimes = [];
  
  bool _showControls = true;
  Timer? _controlsTimer;

  int? _lastAniListSyncedEpisode;
  int? _lastAniListWatchingEpisode;

  SearchResult? get _selectedMedia => ref.read(selectedMediaProvider);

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
  Future<void> _initializePlayer({Duration? startPositionOverride}) async {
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

      final playerRepo = ref.read(playerRepositoryProvider);
      final subDubPref = ref.read(animeSubDubProvider);
      final qualityPref = ref.read(videoQualityProvider);

      int? malId;
      try {
        final repository = ref.read(animeRepositoryProvider);
        final detailsResult = await repository.getAnimeDetails(widget.mediaId);
        final anime = detailsResult.fold((val) => val, (_) => null);
        if (anime != null) {
          malId = anime.malId;
        }
      } catch (_) {}

      final source = await playerRepo.resolveSource(
        title: media.title ?? media.name ?? '',
        season: widget.season,
        episode: _currentEpisode,
        subDubPreference: subDubPref,
        preferredQuality: qualityPref,
        anilistId: widget.mediaId,
        malId: malId,
        onStatusUpdate: (status) {
          if (mounted) {
            setState(() {
              _currentProvider = status;
            });
          }
        },
      );

      if (source == null) {
        throw Exception('Failed to resolve streaming source');
      }

      // Fetch starting position from watch history or override
      Duration? startAt = startPositionOverride;
      if (startAt == null) {
        try {
          final history = await ref.read(mediaHistoryProvider(widget.mediaId).future);
          if (history != null) {
            if (media.mediaType == 'tv') {
              final epKey = 's${widget.season}e$_currentEpisode';
              final epProgress = history.episodes[epKey];
              if (epProgress != null) {
                final pos = epProgress.lastPositionSeconds;
                final dur = epProgress.totalDurationSeconds;
                if (pos < dur * 0.95) {
                  startAt = Duration(seconds: pos);
                }
              }
            } else {
              final pos = history.lastPositionSeconds;
              final dur = history.totalDurationSeconds;
              if (pos < dur * 0.95) {
                startAt = Duration(seconds: pos);
              }
            }
          }
        } catch (_) {}
      }

      List<SkipTime> skipTimes = [];
      if (malId != null) {
        try {
          skipTimes = await AniSkipService.getSkipTimes(malId, _currentEpisode);
        } catch (_) {}
      }

      if (mounted) {
        setState(() {
          _streamSource = source;
          _startAt = startAt;
          _skipTimes = skipTimes;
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
      final repository = ref.read(animeRepositoryProvider);
      final result = await repository.getSeasonEpisodes(
        anilistId: widget.mediaId,
        seasonNumber: widget.season,
      );
      final epList = result.fold((list) => list, (fail) => <Episode>[]);
      final seasonData = SeasonData(
        episodes: epList.map((ep) => EpisodeData(
          episodeNumber: ep.episodeNumber,
          episodeName: ep.episodeName,
          overview: ep.overview,
          stillPath: ep.stillPath,
          voteAverage: ep.voteAverage,
          runtime: ep.runtime,
          airDate: ep.airDate,
        )).toList(),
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
        _streamSource = null;
        _lastAniListSyncedEpisode = null;
        _lastAniListWatchingEpisode = null;
      });
      _initializePlayer();
    }
  }

  Future<void> _saveWebViewProgress(double currentTime, double duration) async {
    final media = _selectedMedia;
    if (media == null) return;

    final historyController = ref.read(watchHistoryControllerProvider);
    await historyController.updateProgress(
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
  }

  Future<void> _markWebViewAsCompleted(double duration) async {
    final media = _selectedMedia;
    if (media == null) return;

    final historyController = ref.read(watchHistoryControllerProvider);
    await historyController.updateProgress(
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



  Widget _buildEpisodePlaceholder() {
    return Container(
      color: Colors.white.withValues(alpha: 0.05),
      child: const Center(
        child: Icon(
          Icons.play_arrow_rounded,
          color: Colors.white30,
          size: 32,
        ),
      ),
    );
  }

  void _showEpisodesOverlay() {
    if (_currentSeasonData == null) return;
    _controlsTimer?.cancel();

    final currentEpisodeIndex = _currentSeasonData!.episodes.indexWhere(
      (ep) => ep.episodeNumber == _currentEpisode,
    );
    final initialOffset = currentEpisodeIndex > 0 ? (currentEpisodeIndex * 110.0) : 0.0;
    final scrollController = ScrollController(initialScrollOffset: initialOffset);

    showModalBottomSheet(
      context: context,
      backgroundColor: NamizoTheme.surface,
      isScrollControlled: true,
      elevation: 10,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag Handle Indicator
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 8, bottom: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Episodes',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Episodes List
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: _currentSeasonData!.episodes.length,
                  itemBuilder: (context, index) {
                    final ep = _currentSeasonData!.episodes[index];
                    final isCurrent = ep.episodeNumber == _currentEpisode;
                    final stillUrl = resolveImageUrl(ep.stillPath) ?? '';
                    final titleText = ep.episodeName ?? 'Episode ${ep.episodeNumber}';
                    
                    return InkWell(
                      onTap: () {
                        Navigator.pop(context);
                        setState(() {
                          _currentEpisode = ep.episodeNumber;
                          _streamSource = null;
                        });
                        _initializePlayer();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: Colors.white.withValues(alpha: 0.05),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 16:9 Thumbnail
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: SizedBox(
                                    width: 130,
                                    height: 73, // 130 * 9 / 16 = 73
                                    child: stillUrl.isNotEmpty
                                        ? CachedNetworkImage(
                                            imageUrl: stillUrl,
                                            fit: BoxFit.cover,
                                            placeholder: (context, url) => Container(
                                              color: Colors.white.withValues(alpha: 0.05),
                                              child: const Center(
                                                child: SizedBox(
                                                  width: 20,
                                                  height: 20,
                                                  child: CircularProgressIndicator(
                                                    color: NamizoTheme.primary,
                                                    strokeWidth: 2,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            errorWidget: (context, url, error) => _buildEpisodePlaceholder(),
                                          )
                                        : _buildEpisodePlaceholder(),
                                  ),
                                ),
                                if (isCurrent)
                                  Positioned.fill(
                                    child: Container(
                                      color: Colors.black54,
                                      child: const Center(
                                        child: Icon(
                                          Icons.play_arrow_rounded,
                                          color: NamizoTheme.primary,
                                          size: 36,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(width: 16),
                            // Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${ep.episodeNumber}. $titleText',
                                    style: TextStyle(
                                      color: isCurrent ? NamizoTheme.primary : Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    ep.overview ?? 'No description available.',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                      height: 1.3,
                                    ),
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = _selectedMedia;
    final title = media?.title ?? media?.name ?? 'Video';
    final isDirect = _streamSource is DirectSource;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) => isDirect ? null : _userActivityDetected(),
          onPointerMove: (_) => isDirect ? null : _userActivityDetected(),
          child: Stack(
            children: [
              // Video Player
              if (!_isLoading && _streamSource != null)
                Positioned.fill(
                  child: _streamSource is DirectSource
                      ? NativePlayer(
                          key: ValueKey((_streamSource as DirectSource).m3u8Url),
                          url: (_streamSource as DirectSource).m3u8Url,
                          headers: (_streamSource as DirectSource).headers,
                          startAt: _startAt,
                          title: title,
                          subtitle: media?.mediaType == 'tv'
                              ? 'Season ${widget.season} • Episode $_currentEpisode'
                              : 'Movie',
                          availableQualities: (_streamSource as DirectSource).availableQualities,
                          currentQuality: ref.watch(videoQualityProvider),
                          currentSubDub: ref.watch(animeSubDubProvider),
                          skipTimes: _skipTimes,
                          onQualityChanged: (quality) {
                            ref.read(videoQualityProvider.notifier).setQuality(quality);
                            _initializePlayer(startPositionOverride: _currentPosition);
                          },
                          onSubDubChanged: (subDub) {
                            ref.read(animeSubDubProvider.notifier).setPreference(subDub);
                            _initializePlayer(startPositionOverride: _currentPosition);
                          },
                          onProgress: (position, duration) {
                            _currentPosition = position;
                            _handlePlayerEvent('time', position.inSeconds.toDouble(), duration.inSeconds.toDouble());
                          },
                          onEnded: () {
                            _handlePlayerEvent('complete', 0, 0);
                          },
                          onBack: () => Navigator.of(context).pop(),
                          onEpisodes: media?.mediaType == 'tv' ? _showEpisodesOverlay : null,
                        )
                      : Center(
                          child: AspectRatio(
                            aspectRatio: 16 / 9,
                            child: WebViewPlayer(
                              key: ValueKey((_streamSource as EmbedSource).embedUrl),
                              streamUrl: (_streamSource as EmbedSource).embedUrl,
                              title: title,
                              headers: (_streamSource as EmbedSource).headers,
                              isM3U8: false,
                              isDirect: false,
                              onPlayerEvent: _handlePlayerEvent,
                            ),
                          ),
                        ),
                ),

              // Overlays (only for WebView / loading states)
              if (!isDirect) ...[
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
              ],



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
                                  _streamSource = null;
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
