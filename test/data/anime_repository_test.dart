import 'package:flutter_test/flutter_test.dart';
import 'package:namizo/core/result.dart';
import 'package:namizo/domain/anime/anime.dart';
import 'package:namizo/data/anime/local.dart';
import 'package:namizo/data/anime/anilist.dart';
import 'package:namizo/data/anime/tvdb.dart';
import 'package:namizo/data/anime/mapping.dart';
import 'package:namizo/data/anime/repository.dart';
import 'package:namizo/models/media/season_info.dart' as legacy;
import 'package:namizo/models/tvdb/tvdb_models.dart';

class FakeAnimeLocalDataSource implements AnimeLocalDataSource {
  final Map<int, Anime> cache = {};

  @override
  Future<Anime?> getCachedAnime(int anilistId) async {
    return cache[anilistId];
  }

  @override
  Future<void> cacheAnime(Anime anime, Duration ttl) async {
    cache[anime.id] = anime;
  }

  @override
  Future<void> clearExpired() async {}

  @override
  Future<void> clearAll() async {
    cache.clear();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeAnimeAniListDataSource implements AnimeAniListDataSource {
  final Map<int, Map<String, dynamic>> details = {};

  @override
  Future<Map<String, dynamic>?> getAnimeDetailsById(int id) async {
    return details[id];
  }

  @override
  Future<Map<String, dynamic>?> getAnimeDetailsByMalId(int malId) async {
    return details[malId];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeAnimeTvdbDataSource implements AnimeTvdbDataSource {
  final Map<int, legacy.SeriesInfo> seriesInfos = {};

  @override
  Future<legacy.SeriesInfo> getSeriesInfo(int malId) async {
    return seriesInfos[malId] ?? legacy.SeriesInfo(numberOfSeasons: 1, seasons: []);
  }

  @override
  Future<TvdbArtworkMetadata?> getArtworkForMalId(int malId) async {
    return const TvdbArtworkMetadata(
      logoUrl: 'https://tvdb.logo',
      posterUrl: 'https://tvdb.poster',
    );
  }

  @override
  Future<List<TvdbArtworkItem>> getAllArtworkForMalId(int malId) async {
    return const [
      TvdbArtworkItem(
        url: 'https://tvdb.poster',
        thumbnailUrl: 'https://tvdb.poster',
        type: 'poster',
        language: 'eng',
        score: 100.0,
      ),
      TvdbArtworkItem(
        url: 'https://tvdb.banner',
        thumbnailUrl: 'https://tvdb.banner',
        type: 'banner',
        language: 'eng',
        score: 95.0,
      ),
      TvdbArtworkItem(
        url: 'https://tvdb.backdrop',
        thumbnailUrl: 'https://tvdb.backdrop',
        type: 'background',
        language: 'eng',
        score: 90.0,
      ),
      TvdbArtworkItem(
        url: 'https://tvdb.logo',
        thumbnailUrl: 'https://tvdb.logo',
        type: 'clearlogo',
        language: 'eng',
        score: 85.0,
      ),
    ];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeAnimeMappingDataSource implements AnimeMappingDataSource {
  final Map<int, TvdbMappingEntry> mappings = {};

  @override
  Future<TvdbMappingEntry?> getMappingForMalId(int malId) async {
    return mappings[malId];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('AnimeRepositoryImpl', () {
    late FakeAnimeLocalDataSource local;
    late FakeAnimeAniListDataSource aniList;
    late FakeAnimeTvdbDataSource tvdb;
    late FakeAnimeMappingDataSource mapping;
    late AnimeRepositoryImpl repository;

    setUp(() {
      local = FakeAnimeLocalDataSource();
      aniList = FakeAnimeAniListDataSource();
      tvdb = FakeAnimeTvdbDataSource();
      mapping = FakeAnimeMappingDataSource();
      repository = AnimeRepositoryImpl(local, aniList, tvdb, mapping);
    });

    test('getAnimeDetails returns cached anime on cache hit', () async {
      final mockAnime = Anime(
        id: 42,
        title: 'Cached Title',
        genres: const ['Action'],
        adult: false,
        tvdbSeason: 1,
        numberOfSeasons: 1,
        seasons: const [],
      );
      local.cache[42] = mockAnime;

      final result = await repository.getAnimeDetails(42);
      expect(result.isOk, isTrue);

      final value = result.fold((a) => a, (f) => null);
      expect(value?.title, equals('Cached Title'));
    });

    test('getAnimeDetails performs full remote fetch and caches on miss', () async {
      aniList.details[1337] = {
        'id': 1337,
        'idMal': 1337,
        'title': {
          'userPreferred': 'AniList Title',
          'english': 'AniList Title',
        },
        'coverImage': {
          'large': 'https://anilist.poster',
        },
        'genres': ['Comedy'],
      };
      mapping.mappings[1337] = const TvdbMappingEntry(
        malId: 1337,
        tvdbId: 9999,
        tvdbSeason: 1,
        start: 0,
        useMapping: true,
      );

      final result = await repository.getAnimeDetails(1337);
      expect(result.isOk, isTrue);

      final value = result.fold((a) => a, (f) => null);
      expect(value?.title, equals('AniList Title'));
      expect(value?.logoPath, equals('https://tvdb.logo'));
      expect(value?.posterPath, equals('https://tvdb.poster'));

      expect(local.cache[1337], isNotNull);
      expect(local.cache[1337]?.title, equals('AniList Title'));
    });

    test('getAnimeDetails handles nullable episodes and fields safely', () async {
      aniList.details[1447] = {
        'id': 1447,
        'idMal': 1447,
        'title': {
          'userPreferred': 'Currently Airing Title',
        },
        'coverImage': {
          'large': 'https://anilist.poster',
        },
        'episodes': null,
        'genres': ['Drama'],
      };
      mapping.mappings[1447] = const TvdbMappingEntry(
        malId: 1447,
        tvdbId: 0,
        tvdbSeason: 1,
        start: 0,
        useMapping: false,
      );

      final result = await repository.getAnimeDetails(1447);
      expect(result.isOk, isTrue);

      final value = result.fold((a) => a, (f) => null);
      expect(value?.title, equals('Currently Airing Title'));
      expect(value?.seasons.first.episodeCount, equals(1));
    });
  });
}
