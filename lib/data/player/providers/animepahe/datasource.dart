import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:namizo/services/cloudflare_bypass_service.dart';

void _log(String msg) {
  if (kDebugMode) debugPrint('🎌 AnimepaheDS: $msg');
}

/// Represents a single kwik embed link extracted from an Animepahe episode page.
class KwikEmbedLink {
  final String url;
  final String audio; // 'jpn' = sub, anything else = dub
  final String resolution; // e.g. '1080', '720'

  const KwikEmbedLink({
    required this.url,
    required this.audio,
    required this.resolution,
  });

  bool get isSub => audio == 'jpn';
}

/// Fetches episode-level data from Animepahe once a [providerSession] is known.
///
/// Responsibilities:
///   - [findEpisodeSession]: paginates the release API to find the episode-
///     specific session UUID for a given target episode number.
///   - [getEmbedUrls]: fetches the /play/ page and extracts all kwik embed links.
///
/// Does NOT handle show-level session resolution — that is [PlayerMappingDataSource].
class AnimepaheDataSource {
  final CloudflareBypassService _bypass;

  AnimepaheDataSource(this._bypass);

  /// Robustly converts whatever Animepahe sends (int, double, string) to int.
  /// Handles values like 1.0, "13.5" etc. by truncating the decimal part.
  int? _parseEpNum(dynamic raw) {
    if (raw == null) return null;
    if (raw is num) return raw.toInt();
    return int.tryParse(raw.toString().split('.').first);
  }

  /// Scans the paginated release API for [providerSession] to find the
  /// episode-specific session matching [targetEpisode].
  ///
  /// Returns null if the episode is not found within 10 pages.
  Future<String?> findEpisodeSession(
    String providerSession,
    int targetEpisode,
  ) async {
    _log('findEpisodeSession: session=$providerSession target=$targetEpisode');
    for (int page = 1; page <= 10; page++) {
      final url =
          'https://animepahe.pw/api?m=release&id=$providerSession&sort=episode_asc&page=$page';
      final body = await _bypass.fetchViaWebView(url);
      if (body == null) {
        _log('findEpisodeSession: null body on page $page');
        return null;
      }

      try {
        final json = jsonDecode(body);
        final episodes = json['data'] as List?;
        if (episodes == null || episodes.isEmpty) return null;

        for (final ep in episodes) {
          final epNum = _parseEpNum(ep['episode']);
          if (epNum == targetEpisode) {
            final epSession = ep['session'] as String;
            _log('findEpisodeSession: found ep $targetEpisode → $epSession (page $page)');
            return epSession;
          }
        }

        if (json['last_page'] == page) {
          _log('findEpisodeSession: reached last page ($page) without finding ep $targetEpisode');
          return null;
        }
      } catch (e) {
        _log('findEpisodeSession: parse error on page $page: $e');
        return null;
      }
    }
    _log('findEpisodeSession: exhausted 10 pages');
    return null;
  }

  /// Fetches the Animepahe /play/ page and extracts all kwik embed links with
  /// their audio track and resolution metadata.
  ///
  /// Results are sorted descending by resolution (1080 first).
  Future<List<KwikEmbedLink>> getEmbedUrls(
    String providerSession,
    String episodeSession,
  ) async {
    final playUrl = 'https://animepahe.pw/play/$providerSession/$episodeSession';
    _log('getEmbedUrls: fetching $playUrl');

    final html = await _bypass.fetchViaWebView(playUrl);
    if (html == null || !html.contains('kwik')) {
      _log('getEmbedUrls: no kwik links in response');
      return [];
    }

    final tagRegex =
        RegExp(r'<[^>]+data-src="(https://kwik\.cx/e/[^"]+)"[^>]*>');
    final links = <KwikEmbedLink>[];

    for (final match in tagRegex.allMatches(html)) {
      final tag = match.group(0)!;
      final src = match.group(1)!;
      final audio =
          RegExp(r'data-audio="([^"]+)"').firstMatch(tag)?.group(1) ?? 'jpn';
      final resolution =
          RegExp(r'data-resolution="([^"]+)"').firstMatch(tag)?.group(1) ?? '720';

      links.add(KwikEmbedLink(url: src, audio: audio, resolution: resolution));
    }

    links.sort((a, b) =>
        (int.tryParse(b.resolution) ?? 0)
            .compareTo(int.tryParse(a.resolution) ?? 0));

    _log('getEmbedUrls: found ${links.length} kwik links');
    return links;
  }
}
