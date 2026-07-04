import 'package:flutter/foundation.dart';
import 'package:namizo/domain/player/provider.dart';
import 'package:namizo/domain/player/source.dart';
import 'package:namizo/data/player/kwik_extractor.dart';
import 'package:namizo/data/player/hls_proxy.dart';
import 'mapping.dart';
import 'datasource.dart';

void _log(String msg) {
  if (kDebugMode) debugPrint('📡 AnimepaheProvider: $msg');
}

/// [StreamingProvider] implementation for Animepahe (animepahe.pw).
///
/// Internally uses:
///   - [AnimepaheMappingDataSource] — resolves the show session + absolute
///     episode number via MAL-Sync / AniZip / text-search (with local cache).
///   - [AnimepaheDataSource] — paginates the release API and extracts kwik
///     embed URLs from the episode play page.
///   - [KwikExtractorService] — extracts the raw .m3u8 URL from kwik embeds.
///   - [HlsProxyService] — proxies HLS segments to work around referer checks.
class AnimepaheStreamingProvider implements StreamingProvider {
  final AnimepaheMappingDataSource _mapping;
  final AnimepaheDataSource _datasource;
  final HlsProxyService _hlsProxy = HlsProxyService.instance;

  AnimepaheStreamingProvider(this._mapping, this._datasource);

  @override
  String get id => 'animepahe';

  @override
  String get displayName => 'Animepahe';

  @override
  Future<StreamSource?> resolveSource({
    required int anilistId,
    required int episodeNumber,
    int? malId,
    String title = '',
    int season = 1,
    String subDub = 'sub',
    String preferredQuality = 'auto',
    void Function(String status)? onStatusUpdate,
  }) async {
    try {
      // ── 1. Resolve show session + absolute episode number ─────────────────
      onStatusUpdate?.call('[$displayName] Mapping session...');
      _log('resolveSource: "$title" s$season e$episodeNumber '
          'anilistId=$anilistId malId=$malId');

      final mapping = await _mapping.resolve(
        anilistId: anilistId,
        malId: malId,
        title: title,
        season: season,
        episodeNumber: episodeNumber,
      );

      if (mapping == null) {
        _log('Could not resolve provider session — giving up');
        return null;
      }

      _log('providerSession=${mapping.providerSession} '
          'absoluteEp=${mapping.absoluteEpisodeNumber}');

      // ── 2. Find the episode-specific session ──────────────────────────────
      // Primary: season-local episode number (Animepahe seasons number from 1,
      //          matching AniList's per-season numbering).
      // Secondary: absoluteEpisodeNumber — fallback for shows that Animepahe
      //            indexes globally (some older entries).
      onStatusUpdate?.call('[$displayName] Fetching episode list...');
      String? episodeSession = await _datasource.findEpisodeSession(
        mapping.providerSession,
        episodeNumber,
      );

      if (episodeSession == null &&
          mapping.absoluteEpisodeNumber != null &&
          mapping.absoluteEpisodeNumber != episodeNumber) {
        _log('ep $episodeNumber not found; retrying with '
            'absoluteEp ${mapping.absoluteEpisodeNumber}');
        onStatusUpdate?.call('[$displayName] Retrying with absolute episode...');
        episodeSession = await _datasource.findEpisodeSession(
          mapping.providerSession,
          mapping.absoluteEpisodeNumber!,
        );
      }

      if (episodeSession == null) {
        _log('Episode $episodeNumber not found in session '
            '${mapping.providerSession}');
        // Evict stale session so next call re-resolves via MAL-Sync
        await _mapping.invalidate(anilistId);
        return null;
      }

      // ── 3. Extract kwik embed URLs ────────────────────────────────────────
      onStatusUpdate?.call('[$displayName] Extracting stream links...');
      final embedLinks = await _datasource.getEmbedUrls(
        mapping.providerSession,
        episodeSession,
      );

      if (embedLinks.isEmpty) {
        _log('No kwik links found');
        return null;
      }

      // Filter by sub/dub preference, fall back to first available
      final wantSub = subDub.toLowerCase() != 'dub';
      final audioMatches = embedLinks.where((l) => wantSub ? l.isSub : !l.isSub).toList();
      final candidates = audioMatches.isNotEmpty ? audioMatches : embedLinks;

      // Filter by quality preference
      final cleanQuality = preferredQuality.replaceAll(RegExp(r'\D'), '');
      KwikEmbedLink selected;
      if (cleanQuality.isNotEmpty && cleanQuality != 'auto') {
        selected = candidates.firstWhere(
          (l) => l.resolution == cleanQuality,
          orElse: () => candidates.first,
        );
      } else {
        selected = candidates.first;
      }

      // ── 4. Extract m3u8 from kwik ─────────────────────────────────────────
      onStatusUpdate?.call('[$displayName] Extracting video stream...');
      final extraction = await KwikExtractorService.extract(selected.url);

      if (extraction != null) {
        onStatusUpdate?.call('[$displayName] Starting local proxy...');
        await _hlsProxy.start();

        final proxiedUrl = _hlsProxy.getProxyUrl(
          extraction.m3u8Url,
          extraction.userAgent,
          extraction.cookies,
          referer: selected.url,
        );

        final qualities = embedLinks
            .map((l) => '${l.resolution}p')
            .toSet()
            .toList()
          ..sort((a, b) =>
              (int.tryParse(b.replaceAll('p', '')) ?? 0)
                  .compareTo(int.tryParse(a.replaceAll('p', '')) ?? 0));

        return DirectSource(
          m3u8Url: proxiedUrl,
          headers: {
            'User-Agent': extraction.userAgent,
            'Referer': 'https://kwik.cx/',
          },
          subtitleTracks: const [],
          availableQualities: qualities,
        );
      }

      // ── 5. Fallback: EmbedSource ──────────────────────────────────────────
      _log('Kwik extraction failed, returning EmbedSource');
      return EmbedSource(
        embedUrl: selected.url,
        headers: const {
          'Referer': 'https://kwik.cx/',
          'User-Agent':
              'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
        },
      );
    } catch (e, st) {
      _log('Unhandled error: $e\n$st');
      return null;
    }
  }
}
