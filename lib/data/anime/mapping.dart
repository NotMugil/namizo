import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:dio/dio.dart';
import 'package:namizo/cache/database.dart';
import 'package:namizo/cache/dao/anime.dart';
import 'package:namizo/models/tvdb/tvdb_models.dart';


class AnimeMappingDataSource {
  final AnimeDao _animeDao;
  final Dio _dio;

  AnimeMappingDataSource(this._animeDao, this._dio);

  Future<TvdbMappingEntry?> getMappingForMalId(int malId) async {
    // 1. Check local mappings table
    final cached = await _animeDao.getTvdbMapping(malId);
    if (cached != null && cached.tvdbId > 0) {
      return TvdbMappingEntry(
        malId: cached.malId,
        tvdbId: cached.tvdbId,
        tvdbSeason: cached.tvdbSeason,
        start: 0,
        useMapping: true,
      );
    }

    // 2. Call ARM API
    try {
      final response = await _dio.get<dynamic>(
        'https://arm.haglund.dev/api/v2/ids',
        queryParameters: {
          'source': 'myanimelist',
          'id': malId,
        },
      );
      final data = response.data;
      if (data is Map) {
        final tvdbId = (data['thetvdb'] as num?)?.toInt();
        if (tvdbId != null && tvdbId > 0) {
          final tvdbSeason = (data['thetvdb-season'] as num?)?.toInt() ?? 1;
          final entry = TvdbMappingEntry(
            malId: malId,
            tvdbId: tvdbId,
            tvdbSeason: tvdbSeason,
            start: 0,
            useMapping: true,
          );
          // Persist to local DB
          await _animeDao.saveTvdbMapping(TvdbMappingTableData(
            malId: malId,
            tvdbId: tvdbId,
            tvdbSeason: tvdbSeason,
            updatedAt: DateTime.now(),
          ));
          return entry;
        }
      }
    } catch (_) {
      // Degrade gracefully, don't fail, proceed to fallback
    }

    // 3. Fallback to bundled static snapshot
    try {
      final jsonString = await rootBundle.loadString('assets/anime-list.json');
      final List<dynamic> jsonList = jsonDecode(jsonString) as List<dynamic>;
      for (final item in jsonList) {
        if (item is Map) {
          final malIdVal = (item['mal_id'] as num?)?.toInt();
          final anilistIdVal = (item['anilist_id'] as num?)?.toInt();
          if (malIdVal == malId || anilistIdVal == malId) {
            final tvdbId = (item['thetvdb_id'] as num?)?.toInt();
            if (tvdbId != null && tvdbId > 0) {
              final entry = TvdbMappingEntry(
                malId: malId,
                tvdbId: tvdbId,
                tvdbSeason: 1,
                start: 0,
                useMapping: true,
              );
              // Persist to local DB
              await _animeDao.saveTvdbMapping(TvdbMappingTableData(
                malId: malId,
                tvdbId: tvdbId,
                tvdbSeason: 1,
                updatedAt: DateTime.now(),
              ));
              return entry;
            }
          }
        }
      }
    } catch (_) {
      // Fallback read failed
    }

    return null;
  }
}
