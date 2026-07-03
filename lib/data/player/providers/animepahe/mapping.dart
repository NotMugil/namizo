import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:namizo/cache/dao/player.dart';
import 'package:namizo/cache/database.dart';
import 'package:namizo/services/cloudflare_bypass_service.dart';

void _log(String msg) {
  if (kDebugMode) debugPrint('🗺️  AnimepaheMapping: $msg');
}

/// Resolved output of the Animepahe mapping pipeline.
class AnimepaheMapping {
  /// The Animepahe show-level session UUID.
  final String providerSession;

  /// The absolute (globally-sequential) episode number on Animepahe.
  /// May be null when AniZip has no mapping for this episode; callers
  /// should fall back to the season-local [episodeNumber] in that case.
  final int? absoluteEpisodeNumber;

  const AnimepaheMapping({
    required this.providerSession,
    required this.absoluteEpisodeNumber,
  });
}

/// Resolves (anilistId, episodeNumber) → (animepaheSession, absoluteEpisodeNumber).
///
/// Pipeline (in priority order, each step has its own 5s timeout):
///   1. Local Drift cache keyed by ('animepahe', anilistId) — hit = no network.
///   2. MAL-Sync  → maps malId → Animepahe session UUID.
///   3. AniZip    → maps (anilistId, episodeNumber) → absoluteEpisodeNumber.
///      INVARIANT: each AniList ID is one season, so AniZip's seasonNumber
///      is always 1 for every episode in the response. Filter by episodeNumber
///      only — never by seasonNumber — or the lookup will always miss.
///   4. Text-search fallback (only when malId is unknown) — searches Animepahe
///      by title. Explicitly gated: never runs when malId is known, to prevent
///      a wrong-season text-match silently overriding a MAL-Sync result.
class AnimepaheMappingDataSource {
  static const _providerId = 'animepahe';

  final PlayerDao _dao;
  final CloudflareBypassService _bypass;

  AnimepaheMappingDataSource(this._dao, this._bypass);

  Future<AnimepaheMapping?> resolve({
    int? anilistId,
    int? malId,
    required String title,
    required int season,
    required int episodeNumber,
  }) async {
    String? providerSession;
    int? absoluteEpisodeNumber;

    // ── 1. Cache ─────────────────────────────────────────────────────────────
    if (anilistId != null) {
      final cached = await _dao.getSession(_providerId, anilistId);
      if (cached != null) {
        _log('Cache hit: session=${cached.providerSession} for anilistId=$anilistId');
        providerSession = cached.providerSession;
      }
    }

    // ── 2. MAL-Sync ──────────────────────────────────────────────────────────
    if (providerSession == null && malId != null) {
      _log('MAL-Sync: resolving session for malId=$malId');
      try {
        final res = await http
            .get(Uri.parse('https://api.malsync.moe/mal/anime/$malId'))
            .timeout(const Duration(seconds: 5));

        if (res.statusCode == 200) {
          final data = jsonDecode(res.body);
          final paheData = data['Sites']?['animepahe'];
          if (paheData != null && paheData.isNotEmpty) {
            String? raw = paheData.values.first['identifier'] as String?;

            // Legacy numeric ID → resolve to UUID via redirect
            if (raw != null && int.tryParse(raw) != null) {
              _log('MAL-Sync: legacy numeric ID $raw, resolving to UUID...');
              final finalUrl = await _bypass
                  .getFinalUrlViaWebView('https://animepahe.pw/a/$raw');
              if (finalUrl != null && finalUrl.contains('/anime/')) {
                raw = finalUrl.split('/anime/').last;
                _log('MAL-Sync: resolved to UUID $raw');
              } else {
                raw = null;
              }
            }

            if (raw != null) {
              providerSession = raw;
              _log('MAL-Sync: session=$providerSession');

              if (anilistId != null) {
                await _dao.saveSession(PlayerSessionMappingData(
                  providerName: _providerId,
                  anilistId: anilistId,
                  providerSession: providerSession,
                  updatedAt: DateTime.now(),
                ));
              }
            }
          }
        }
      } catch (e) {
        _log('MAL-Sync failed: $e');
      }
    }

    // ── 3. AniZip — absoluteEpisodeNumber ────────────────────────────────────
    if (anilistId != null) {
      _log('AniZip: resolving absoluteEpisodeNumber for anilistId=$anilistId ep=$episodeNumber');
      try {
        final res = await http
            .get(Uri.parse('https://api.ani.zip/mappings?anilist_id=$anilistId'))
            .timeout(const Duration(seconds: 5));

        if (res.statusCode == 200) {
          final data = jsonDecode(res.body);
          final episodesMap = data['episodes'] as Map<String, dynamic>?;
          if (episodesMap != null) {
            for (final ep in episodesMap.values) {
              if (ep is Map) {
                // INVARIANT: do not filter by seasonNumber here.
                // Each AniList ID is one season; AniZip always reports
                // seasonNumber==1 for every episode of this entry, regardless
                // of how many overall franchise seasons exist.
                final rawE = ep['episodeNumber'];
                final epNum = rawE is num ? rawE.toInt() : int.tryParse('$rawE');
                if (epNum == episodeNumber) {
                  final rawAbs = ep['absoluteEpisodeNumber'];
                  absoluteEpisodeNumber =
                      rawAbs is num ? rawAbs.toInt() : int.tryParse('$rawAbs');
                  _log('AniZip: absoluteEpisodeNumber=$absoluteEpisodeNumber');
                  break;
                }
              }
            }
          }
        }
      } catch (e) {
        _log('AniZip failed: $e');
      }
    }

    // ── 4. Text-search fallback (only when malId is unknown) ─────────────────
    // If malId was known but MAL-Sync returned nothing, we do NOT fall back to
    // text search — an unrecognised title is a cleaner failure than a wrong-
    // season text-match. Text search is last resort for titles with no MAL ID.
    if (providerSession == null && malId == null) {
      final queryTitle = season > 1 ? '$title Season $season' : title;
      _log('Text-search fallback for "$queryTitle" (no malId available)');
      providerSession = await _textSearchSession(queryTitle, title);
      if (providerSession != null && anilistId != null) {
        await _dao.saveSession(PlayerSessionMappingData(
          providerName: _providerId,
          anilistId: anilistId,
          providerSession: providerSession,
          updatedAt: DateTime.now(),
        ));
      }
    }

    if (providerSession == null) {
      _log('Could not resolve providerSession for "$title" '
          '(anilistId=$anilistId, malId=$malId)');
      return null;
    }

    return AnimepaheMapping(
      providerSession: providerSession,
      absoluteEpisodeNumber: absoluteEpisodeNumber,
    );
  }

  /// Searches Animepahe by title string — only used in the text-search path.
  Future<String?> _textSearchSession(
      String queryTitle, String fallbackTitle) async {
    try {
      final url =
          'https://animepahe.pw/api?m=search&q=${Uri.encodeComponent(queryTitle)}';
      final body = await _bypass.fetchViaWebView(url);
      if (body == null) return null;

      final data =
          (jsonDecode(body)['data'] as List?)?.cast<Map<String, dynamic>>();
      if (data == null || data.isEmpty) return null;

      for (final item in data) {
        final t = (item['title'] as String).toLowerCase();
        final type = (item['type'] as String?)?.toUpperCase() ?? '';
        if ((t == queryTitle.toLowerCase() || t == fallbackTitle.toLowerCase()) &&
            type == 'TV') {
          _log('Text-search: exact TV match "${item['title']}"');
          return item['session'] as String;
        }
      }
      for (final item in data) {
        final t = (item['title'] as String).toLowerCase();
        if (t == queryTitle.toLowerCase() || t == fallbackTitle.toLowerCase()) {
          _log('Text-search: exact match (any type) "${item['title']}"');
          return item['session'] as String;
        }
      }
      _log('Text-search: no exact match, using first result "${data[0]['title']}"');
      return data[0]['session'] as String;
    } catch (e) {
      _log('Text-search failed: $e');
      return null;
    }
  }

  /// Evicts the cached session for [anilistId] so the next call re-resolves.
  Future<void> invalidate(int anilistId) =>
      _dao.deleteSession(_providerId, anilistId);
}
