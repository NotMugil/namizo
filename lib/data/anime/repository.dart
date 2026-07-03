import 'package:dio/dio.dart';
import 'package:namizo/core/result.dart';
import 'package:namizo/core/failure.dart';
import 'package:namizo/core/constants.dart';
import 'package:namizo/domain/anime/anime.dart';
import 'package:namizo/domain/anime/episode.dart';
import 'package:namizo/domain/anime/repository.dart';
import 'package:namizo/models/media/season_info.dart' as legacy;
import 'anilist.dart';
import 'tvdb.dart';
import 'mapping.dart';
import 'local.dart';
import 'mapper.dart';

class AnimeRepositoryImpl implements AnimeRepository {
  final AnimeLocalDataSource _local;
  final AnimeAniListDataSource _aniList;
  final AnimeTvdbDataSource _tvdb;
  final AnimeMappingDataSource _mapping;

  AnimeRepositoryImpl(this._local, this._aniList, this._tvdb, this._mapping);

  @override
  Future<Result<Anime, AppFailure>> getAnimeDetails(int anilistId) async {
    try {
      final cached = await _local.getCachedAnime(anilistId);
      if (cached != null) return Ok(cached);

      Map<String, dynamic>? aniListMap;
      try {
        aniListMap = await _aniList.getAnimeDetailsById(anilistId);
      } catch (e) {
        if (e is DioException && e.response?.statusCode == 404) {
          aniListMap = await _aniList.getAnimeDetailsByMalId(anilistId);
        } else {
          rethrow;
        }
      }

      if (aniListMap == null) {
        aniListMap = await _aniList.getAnimeDetailsByMalId(anilistId);
      }

      if (aniListMap == null) {
        return const Err(NotFoundFailure('Anime details not found in AniList'));
      }

      final malId = aniListMap['idMal'] as int?;
      final mapping = malId != null ? await _mapping.getMappingForMalId(malId) : null;
      final tvdbId = mapping?.tvdbId;

      legacy.SeriesInfo? tvdbSeriesInfo;
      dynamic tvdbArtwork;

      if (tvdbId != null && tvdbId > 0 && malId != null) {
        try {
          final results = await Future.wait([
            _tvdb.getSeriesInfo(malId),
            _tvdb.getArtworkForMalId(malId),
          ]);
          tvdbSeriesInfo = results[0] as legacy.SeriesInfo?;
          tvdbArtwork = results[1];
        } catch (_) {}
      }

      final anime = AnimeMapper.toAnimeEntity(
        aniListMap: aniListMap,
        tvdbId: tvdbId,
        tvdbSeason: mapping?.tvdbSeason,
        tvdbSeriesInfo: tvdbSeriesInfo,
        tvdbArtwork: tvdbArtwork,
      );

      final isAiring = anime.status?.toUpperCase() == 'RELEASING';
      final ttl = isAiring ? longCache : extraLongCache;
      await _local.cacheAnime(anime, ttl);

      return Ok(anime);
    } catch (e) {
      return Err(UnknownFailure(
        message: 'Failed to retrieve anime details',
        originalException: e,
      ));
    }
  }

  @override
  Future<Result<List<Episode>, AppFailure>> getSeasonEpisodes({
    required int anilistId,
    required int seasonNumber,
  }) async {
    try {
      int? malId;
      final cached = await _local.getCachedAnime(anilistId);
      if (cached != null) {
        malId = cached.malId;
      } else {
        final map = await _aniList.getAnimeDetailsById(anilistId);
        malId = map?['idMal'] as int?;
      }

      if (malId == null || malId <= 0) {
        return const Err(NotFoundFailure('MAL ID mapping not found for AniList ID'));
      }

      final seasonData = await _tvdb.getSeasonInfo(malId, seasonNumber);
      final episodes = seasonData.episodes.map(AnimeMapper.toEpisodeEntity).toList();
      return Ok(episodes);
    } catch (e) {
      return Err(UnknownFailure(
        message: 'Failed to retrieve season episodes',
        originalException: e,
      ));
    }
  }

  @override
  Future<Result<List<Anime>, AppFailure>> searchAnime({
    required String query,
    required int page,
    String? language,
    String? sortBy,
  }) async {
    try {
      final payload = await _aniList.searchAnime(
        query: query,
        page: page,
        language: language,
        sortBy: sortBy,
      );
      if (payload == null) return const Ok([]);
      final pageMap = payload['Page'] as Map? ?? {};
      final mediaList = pageMap['media'] as List? ?? [];
      final results = mediaList.map((m) {
        return AnimeMapper.toAnimeEntity(aniListMap: Map<String, dynamic>.from(m));
      }).toList();
      return Ok(results);
    } catch (e) {
      return Err(NetworkFailure(
        message: 'Failed to search anime from AniList',
        originalException: e,
      ));
    }
  }

  @override
  Future<Result<List<Anime>, AppFailure>> browseAnime({
    required int page,
    String? language,
    String? sortBy,
    String? season,
    int? startYear,
    List<String>? genreLabels,
  }) async {
    try {
      final payload = await _aniList.browseAnime(
        page: page,
        language: language,
        sortBy: sortBy,
        season: season,
        startYear: startYear,
        genreLabels: genreLabels,
      );
      if (payload == null) return const Ok([]);
      final pageMap = payload['Page'] as Map? ?? {};
      final mediaList = pageMap['media'] as List? ?? [];
      final results = mediaList.map((m) {
        return AnimeMapper.toAnimeEntity(aniListMap: Map<String, dynamic>.from(m));
      }).toList();
      return Ok(results);
    } catch (e) {
      return Err(NetworkFailure(
        message: 'Failed to browse anime from AniList',
        originalException: e,
      ));
    }
  }

  @override
  Future<Result<List<Anime>, AppFailure>> getRelatedAnime(int anilistId) async {
    try {
      final rawList = await _aniList.getRelatedAnime(anilistId);
      final results = rawList.map((m) {
        return AnimeMapper.toAnimeEntity(aniListMap: m);
      }).toList();
      return Ok(results);
    } catch (e) {
      return Err(NetworkFailure(
        message: 'Failed to fetch related anime',
        originalException: e,
      ));
    }
  }

  @override
  Future<Result<List<Anime>, AppFailure>> getSimilarAnime(int anilistId) async {
    try {
      int? malId;
      final cached = await _local.getCachedAnime(anilistId);
      if (cached != null) {
        malId = cached.malId;
      } else {
        final map = await _aniList.getAnimeDetailsById(anilistId);
        malId = map?['idMal'] as int?;
      }

      if (malId == null || malId <= 0) {
        return const Ok([]);
      }

      final rawList = await _tvdb.getSimilarSeriesForMalId(malId);
      final results = rawList.map((s) {
        return Anime(
          id: s.malId ?? s.tvdbId ?? 0,
          title: s.title,
          posterPath: s.imageUrl,
          genres: const [],
          adult: false,
          tvdbSeason: 1,
          numberOfSeasons: 1,
          seasons: const [],
        );
      }).toList();
      return Ok(results);
    } catch (e) {
      return const Ok([]);
    }
  }
}
