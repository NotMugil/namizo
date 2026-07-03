import 'package:dio/dio.dart';

class AnimeAniListDataSource {
  final Dio _dio;

  AnimeAniListDataSource(this._dio);

  static const String _mediaDetailsQuery = r'''
query MediaDetails($id: Int) {
  Media(id: $id, type: ANIME) {
    id
    idMal
    title {
      userPreferred
      english
      romaji
    }
    coverImage {
      large
    }
    bannerImage
    averageScore
    episodes
    nextAiringEpisode {
      episode
    }
    status
    format
    isAdult
    recommendations(perPage: 12, sort: [RATING_DESC, ID_DESC]) {
      nodes {
        mediaRecommendation {
          idMal
          title {
            userPreferred
          }
          coverImage {
            large
          }
        }
      }
    }
    genres
    startDate {
      year
      month
      day
    }
    description(asHtml: false)
    trailer {
      id
      site
      thumbnail
    }
  }
}
''';

  static const String _mediaDetailsByMalQuery = r'''
query MediaDetailsByMal($malId: Int) {
  Media(idMal: $malId, type: ANIME) {
    id
    idMal
    title {
      userPreferred
      english
      romaji
    }
    coverImage {
      large
    }
    bannerImage
    averageScore
    episodes
    nextAiringEpisode {
      episode
    }
    status
    format
    isAdult
    recommendations(perPage: 12, sort: [RATING_DESC, ID_DESC]) {
      nodes {
        mediaRecommendation {
          idMal
          title {
            userPreferred
          }
          coverImage {
            large
          }
        }
      }
    }
    genres
    startDate {
      year
      month
      day
    }
    description(asHtml: false)
    trailer {
      id
      site
      thumbnail
    }
  }
}
''';

  static const String _animeSearchQuery = r'''
query AnimeSearch(
  $page: Int,
  $perPage: Int,
  $search: String,
  $sort: [MediaSort],
  $genreIn: [String],
  $statusIn: [MediaStatus],
  $formatIn: [MediaFormat],
  $season: MediaSeason,
  $seasonYear: Int,
  $startDateGreater: FuzzyDateInt,
  $startDateLesser: FuzzyDateInt
) {
  Page(page: $page, perPage: $perPage) {
    pageInfo {
      total
      lastPage
      hasNextPage
    }
    media(
      type: ANIME,
      search: $search,
      sort: $sort,
      genre_in: $genreIn,
      status_in: $statusIn,
      format_in: $formatIn,
      season: $season,
      seasonYear: $seasonYear,
      startDate_greater: $startDateGreater,
      startDate_lesser: $startDateLesser,
      isAdult: false
    ) {
      id
      idMal
      title {
        userPreferred
        english
        romaji
      }
      coverImage {
        large
      }
      bannerImage
      averageScore
      episodes
      status
      format
      isAdult
      genres
      startDate {
        year
        month
        day
      }
      description(asHtml: false)
    }
  }
}
''';

  static const String _relatedAnimeByMalIdQuery = r'''
query RelatedAnimeByMalId($malId: Int) {
  Media(idMal: $malId, type: ANIME) {
    relations {
      edges {
        relationType
        node {
          type
          id
          idMal
          format
          isAdult
          title {
            userPreferred
            english
            romaji
          }
          coverImage {
            large
          }
          bannerImage
          averageScore
          startDate {
            year
            month
            day
          }
        }
      }
    }
  }
}
''';

  Future<Map<String, dynamic>?> getAnimeDetailsByMalId(int malId) async {
    if (malId <= 0) return null;
    final response = await _dio.post<dynamic>(
      '',
      data: {
        'query': _mediaDetailsByMalQuery,
        'variables': {'malId': malId},
      },
    );
    final data = response.data;
    if (data is! Map) return null;
    final typed = Map<String, dynamic>.from(data);
    final errors = typed['errors'];
    if (errors is List && errors.isNotEmpty) return null;
    final payload = typed['data'];
    if (payload is! Map) return null;
    final media = payload['Media'];
    if (media is! Map) return null;
    return Map<String, dynamic>.from(media);
  }

  Future<Map<String, dynamic>?> getAnimeDetailsById(int id) async {
    if (id <= 0) return null;
    final response = await _dio.post<dynamic>(
      '',
      data: {
        'query': _mediaDetailsQuery,
        'variables': {'id': id},
      },
    );
    final data = response.data;
    if (data is! Map) return null;
    final typed = Map<String, dynamic>.from(data);
    final errors = typed['errors'];
    if (errors is List && errors.isNotEmpty) return null;
    final payload = typed['data'];
    if (payload is! Map) return null;
    final media = payload['Media'];
    if (media is! Map) return null;
    return Map<String, dynamic>.from(media);
  }

  Future<Map<String, dynamic>?> searchAnime({
    required String query,
    required int page,
    String? language,
    String? sortBy,
  }) async {
    final variablesMap = <String, dynamic>{
      'page': page,
      'perPage': 25,
      'search': query,
      'sort': _mapSortToAniList(sortBy),
    }..removeWhere((key, value) => value == null);

    final response = await _dio.post<dynamic>(
      '',
      data: {
        'query': _animeSearchQuery,
        'variables': variablesMap,
      },
    );
    final data = response.data;
    if (data is! Map) return null;
    final typed = Map<String, dynamic>.from(data);
    final errors = typed['errors'];
    if (errors is List && errors.isNotEmpty) return null;
    final payload = typed['data'];
    if (payload is! Map) return null;
    return Map<String, dynamic>.from(payload);
  }

  Future<Map<String, dynamic>?> browseAnime({
    required int page,
    String? language,
    String? sortBy,
    String? season,
    int? startYear,
    List<String>? genreLabels,
  }) async {
    final normalizedSeason = _mapSeasonToAniList(season);
    final seasonYear = normalizedSeason != null ? startYear : null;
    final startDateGreater = startYear != null && normalizedSeason == null
        ? (startYear * 10000 + 101)
        : null;

    final variablesMap = <String, dynamic>{
      'page': page,
      'perPage': 25,
      'sort': _mapSortToAniList(sortBy),
      'season': normalizedSeason,
      'seasonYear': seasonYear,
      'startDateGreater': startDateGreater,
      'genreIn': genreLabels,
    }..removeWhere((key, value) => value == null);

    final response = await _dio.post<dynamic>(
      '',
      data: {
        'query': _animeSearchQuery,
        'variables': variablesMap,
      },
    );
    final data = response.data;
    if (data is! Map) return null;
    final typed = Map<String, dynamic>.from(data);
    final errors = typed['errors'];
    if (errors is List && errors.isNotEmpty) return null;
    final payload = typed['data'];
    if (payload is! Map) return null;
    return Map<String, dynamic>.from(payload);
  }

  Future<List<Map<String, dynamic>>> getRelatedAnime(int malId) async {
    if (malId <= 0) return const [];
    final response = await _dio.post<dynamic>(
      '',
      data: {
        'query': _relatedAnimeByMalIdQuery,
        'variables': {'malId': malId},
      },
    );
    final data = response.data;
    if (data is! Map) return const [];
    final typed = Map<String, dynamic>.from(data);
    final errors = typed['errors'];
    if (errors is List && errors.isNotEmpty) return const [];
    final payload = typed['data'];
    if (payload is! Map) return const [];
    final media = payload['Media'];
    if (media is! Map) return const [];
    final relationsObj = media['relations'];
    if (relationsObj is! Map) return const [];
    final edges = relationsObj['edges'];
    if (edges is! List) return const [];

    final list = <Map<String, dynamic>>[];
    for (final edge in edges) {
      if (edge is! Map) continue;
      final node = edge['node'];
      if (node is! Map) continue;
      list.add(Map<String, dynamic>.from(node));
    }
    return list;
  }

  List<String> _mapSortToAniList(String? sort) {
    if (sort == 'popularity') return const ['POPULARITY_DESC'];
    if (sort == 'rating') return const ['SCORE_DESC'];
    if (sort == 'year') return const ['START_DATE_DESC'];
    if (sort == 'title') return const ['TITLE_ENGLISH_DESC', 'TITLE_ROMAJI_DESC'];
    return const ['TRENDING_DESC', 'POPULARITY_DESC'];
  }

  String? _mapSeasonToAniList(String? season) {
    if (season == null) return null;
    final s = season.toLowerCase().trim();
    if (s == 'winter') return 'WINTER';
    if (s == 'spring') return 'SPRING';
    if (s == 'summer') return 'SUMMER';
    if (s == 'fall') return 'FALL';
    return null;
  }
}
