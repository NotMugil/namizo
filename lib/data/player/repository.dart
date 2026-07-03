import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:namizo/domain/player/repository.dart';
import 'package:namizo/domain/player/source.dart';
import 'package:namizo/services/scrapers/animepahe_scraper.dart';
import 'kwik_extractor.dart';
import 'hls_proxy.dart';

class PlayerRepositoryImpl implements PlayerRepository {
  final AnimepaheScraperService _scraper;
  final HlsProxyService _hlsProxy = HlsProxyService.instance;

  PlayerRepositoryImpl(this._scraper);

  @override
  Future<StreamSource?> resolveSource({
    required String title,
    required int season,
    required int episode,
    required String subDubPreference,
    int? anilistId,
    int? malId,
    void Function(String status)? onStatusUpdate,
  }) async {
    onStatusUpdate?.call('Fetching episode link...');
    final streamResult = await _scraper.fetchStreamUrl(
      title,
      season,
      episode,
      anilistId: anilistId,
      malId: malId,
      subDub: subDubPreference,
      onStatusUpdate: onStatusUpdate,
    );

    if (streamResult == null) {
      return null;
    }

    final url = streamResult.url;
    if (url.contains('kwik.cx')) {
      onStatusUpdate?.call('Extracting video stream...');
      final extraction = await KwikExtractorService.extract(url);
      if (extraction != null) {
        onStatusUpdate?.call('Starting local proxy...');
        await _hlsProxy.start();
        
        final proxiedUrl = _hlsProxy.getProxyUrl(
          extraction.m3u8Url,
          extraction.userAgent,
          extraction.cookies,
          referer: url,
        );

        final List<SubtitleTrack> subs = streamResult.subtitles.map((s) {
          return SubtitleTrack(
            id: s.lang,
            language: s.lang,
            label: s.lang.toUpperCase(),
          );
        }).toList();

        return DirectSource(
          m3u8Url: proxiedUrl,
          headers: {
            'User-Agent': extraction.userAgent,
            'Referer': 'https://kwik.cx/',
          },
          subtitleTracks: subs,
          availableQualities: streamResult.availableQualities,
        );
      }
    }

    // Fallback: EmbedSource
    return EmbedSource(
      embedUrl: url,
      headers: streamResult.headers,
    );
  }

  @override
  Future<void> dispose() async {
    await _hlsProxy.stop();
  }
}
