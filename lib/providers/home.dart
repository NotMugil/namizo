import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/providers/services.dart';
import 'package:namizo/providers/settings.dart';
import 'package:namizo/di/repositories.dart';
import 'package:namizo/di/datasources.dart';
import 'package:namizo/di/database.dart';
import 'package:namizo/cache/database.dart';
import 'package:namizo/models/media/search_result.dart';
import 'package:namizo/domain/anime/anime.dart';


// ---------------------------------------------------------------------------
// Shared filter helpers
// ---------------------------------------------------------------------------

List<dynamic> _dedupeRowItems(List<dynamic> items) {
  final seenIds = <int>{};
  final seenTitles = <String>{};
  final deduped = <dynamic>[];

  for (final item in items) {
    if (item is! Map) continue;

    final id = (item['id'] as num?)?.toInt();
    final rawTitle = '${item['title'] ?? item['name'] ?? ''}'
        .trim()
        .toLowerCase();

    if (id != null) {
      if (seenIds.contains(id)) continue;
      seenIds.add(id);
    } else {
      if (rawTitle.isNotEmpty && seenTitles.contains(rawTitle)) continue;
      if (rawTitle.isNotEmpty) seenTitles.add(rawTitle);
    }

    deduped.add(item);
  }

  return deduped;
}

List<dynamic> _applyAdultFilter(List<dynamic> items, bool hideAdultContent) {
  if (!hideAdultContent) return items;

  return items
      .where((item) {
        if (item is! Map) return true;
        final map = Map<String, dynamic>.from(item);
        final adultValue = map['adult'];
        if (adultValue == true || adultValue == 1) return false;
        final genres = map['genre_ids'];
        if (genres is List) {
          final genreIds = genres
              .whereType<num>()
              .map((e) => e.toInt())
              .toSet();
          if (genreIds.contains(12)) return false;
        }
        return true;
      })
      .toList(growable: false);
}

// ---------------------------------------------------------------------------
// Curated list providers
// ---------------------------------------------------------------------------

final featuredAnimeProvider = FutureProvider<List<dynamic>>((ref) async {
  final repository = ref.watch(animeRepositoryProvider);
  final hideAdult = ref.watch(hideAdultContentProvider);
  
  final now = DateTime.now();
  String season;
  if (now.month >= 1 && now.month <= 3) {
    season = 'winter';
  } else if (now.month >= 4 && now.month <= 6) {
    season = 'spring';
  } else if (now.month >= 7 && now.month <= 9) {
    season = 'summer';
  } else {
    season = 'fall';
  }
  
  final result = await repository.browseAnime(
    page: 1,
    sortBy: 'popularity',
    season: season,
    startYear: now.year,
  );
  
  final List<Anime> animeList = result.fold((list) => list, (fail) => <Anime>[]);
  final items = animeList.map((e) {
    final map = SearchResult(
      id: e.id,
      title: e.title,
      name: e.title,
      posterPath: e.posterPath,
      backdropPath: e.backdropPath,
      mediaType: 'tv',
      releaseDate: e.releaseDate,
      firstAirDate: e.firstAirDate,
      voteAverage: e.voteAverage,
      overview: e.overview,
      adult: e.adult,
    ).toJson();
    map['mal_id'] = e.malId;
    int? episodeCount;
    if (e.seasons.isNotEmpty) {
      episodeCount = e.seasons.first.episodeCount;
    }
    map['episode_count'] = episodeCount;
    return map;
  }).toList();

  final deduped = _dedupeRowItems(
    _applyAdultFilter(items, hideAdult),
  );

  final candidates = deduped.where((item) {
    if (item is! Map) return false;
    final poster = item['poster_path']?.toString();
    return poster != null && poster.isNotEmpty;
  }).toList();

  return candidates.take(10).toList();
});

final popularAnimeProvider = FutureProvider<List<dynamic>>((ref) async {
  final repository = ref.watch(animeRepositoryProvider);
  final hideAdult = ref.watch(hideAdultContentProvider);
  final result = await repository.browseAnime(page: 1, sortBy: 'popularity');
  final List<Anime> animeList = result.fold((list) => list, (fail) => <Anime>[]);
  final items = animeList.map((e) => SearchResult(
    id: e.id,
    title: e.title,
    name: e.title,
    posterPath: e.posterPath,
    backdropPath: e.backdropPath,
    mediaType: 'tv',
    releaseDate: e.releaseDate,
    firstAirDate: e.firstAirDate,
    voteAverage: e.voteAverage,
    overview: e.overview,
    adult: e.adult,
  ).toJson()).toList();
  return _dedupeRowItems(
    _applyAdultFilter(items, hideAdult),
  );
});

final trendingAnimeProvider = FutureProvider<List<dynamic>>((ref) async {
  final repository = ref.watch(animeRepositoryProvider);
  final hideAdult = ref.watch(hideAdultContentProvider);
  final result = await repository.browseAnime(page: 1, sortBy: 'airing_now');
  final List<Anime> animeList = result.fold((list) => list, (fail) => <Anime>[]);
  final items = animeList.map((e) => SearchResult(
    id: e.id,
    title: e.title,
    name: e.title,
    posterPath: e.posterPath,
    backdropPath: e.backdropPath,
    mediaType: 'tv',
    releaseDate: e.releaseDate,
    firstAirDate: e.firstAirDate,
    voteAverage: e.voteAverage,
    overview: e.overview,
    adult: e.adult,
  ).toJson()).toList();
  return _dedupeRowItems(
    _applyAdultFilter(items, hideAdult),
  );
});

final topRatedAnimeProvider = FutureProvider<List<dynamic>>((ref) async {
  final repository = ref.watch(animeRepositoryProvider);
  final hideAdult = ref.watch(hideAdultContentProvider);
  final result = await repository.browseAnime(page: 1, sortBy: 'score');
  final List<Anime> animeList = result.fold((list) => list, (fail) => <Anime>[]);
  final items = animeList.map((e) => SearchResult(
    id: e.id,
    title: e.title,
    name: e.title,
    posterPath: e.posterPath,
    backdropPath: e.backdropPath,
    mediaType: 'tv',
    releaseDate: e.releaseDate,
    firstAirDate: e.firstAirDate,
    voteAverage: e.voteAverage,
    overview: e.overview,
    adult: e.adult,
  ).toJson()).toList();
  return _dedupeRowItems(
    _applyAdultFilter(items, hideAdult),
  );
});

// ---------------------------------------------------------------------------
// Genre providers — use shared factory to avoid repetition
// ---------------------------------------------------------------------------

FutureProvider<List<dynamic>> _genreProvider(
  String genre, {
  String sortBy = 'popularity',
}) {
  return FutureProvider<List<dynamic>>((ref) async {
    final repository = ref.watch(animeRepositoryProvider);
    final hideAdult = ref.watch(hideAdultContentProvider);
    final result = await repository.browseAnime(
      page: 1,
      sortBy: sortBy,
      genreLabels: [genre],
    );
    final List<Anime> animeList = result.fold((list) => list, (fail) => <Anime>[]);
    final items = animeList.map((e) => SearchResult(
      id: e.id,
      title: e.title,
      name: e.title,
      posterPath: e.posterPath,
      backdropPath: e.backdropPath,
      mediaType: 'tv',
      releaseDate: e.releaseDate,
      firstAirDate: e.firstAirDate,
      voteAverage: e.voteAverage,
      overview: e.overview,
      adult: e.adult,
    ).toJson()).toList();
    return _dedupeRowItems(_applyAdultFilter(items, hideAdult));
  });
}

final romanceAnimeProvider = _genreProvider(
  'Romance',
  sortBy: 'score',
);

final actionAnimeProvider = _genreProvider(
  'Action',
  sortBy: 'popularity',
);

final adventureAnimeProvider = _genreProvider(
  'Adventure',
  sortBy: 'newest',
);

final fantasyAnimeProvider = _genreProvider(
  'Fantasy',
  sortBy: 'score',
);

final userArtworkOverrideProvider = FutureProvider.family<UserArtworkOverrideData?, int>((ref, anilistId) async {
  final dao = ref.watch(animeDaoProvider);
  return dao.getUserArtworkOverride(anilistId);
});

final tvLogoProvider = FutureProvider.family<String?, int>((ref, anilistId) async {
  final override = await ref.watch(userArtworkOverrideProvider(anilistId).future);
  if (override?.logoUrl != null && override!.logoUrl!.isNotEmpty) {
    return override.logoUrl;
  }

  final featured = await ref.watch(featuredAnimeProvider.future);
  final item = featured.firstWhere((e) => e is Map && e['id'] == anilistId, orElse: () => null);
  final malId = item?['mal_id'] as int? ?? 0;
  if (malId <= 0) return null;

  final tvdb = ref.watch(animeTvdbDataSourceProvider);
  return tvdb.getClearLogoUrlForMalId(malId);
});

final tvBannerProvider = FutureProvider.family<String?, int>((ref, anilistId) async {
  final override = await ref.watch(userArtworkOverrideProvider(anilistId).future);
  if (override?.bannerUrl != null && override!.bannerUrl!.isNotEmpty) {
    return override.bannerUrl;
  }
  if (override?.backdropUrl != null && override!.backdropUrl!.isNotEmpty) {
    return override.backdropUrl;
  }

  final featured = await ref.watch(featuredAnimeProvider.future);
  final item = featured.firstWhere((e) => e is Map && e['id'] == anilistId, orElse: () => null);
  final malId = item?['mal_id'] as int? ?? 0;
  if (malId <= 0) return null;

  final tvdb = ref.watch(animeTvdbDataSourceProvider);
  final artwork = await tvdb.getArtworkForMalId(malId);
  return artwork?.bannerUrl ?? artwork?.carouselBackdropUrl;
});

final tvPosterProvider = FutureProvider.family<String?, int>((ref, anilistId) async {
  final override = await ref.watch(userArtworkOverrideProvider(anilistId).future);
  if (override?.posterUrl != null && override!.posterUrl!.isNotEmpty) {
    return override.posterUrl;
  }

  final featured = await ref.watch(featuredAnimeProvider.future);
  final item = featured.firstWhere((e) => e is Map && e['id'] == anilistId, orElse: () => null);
  final malId = item?['mal_id'] as int? ?? 0;
  if (malId <= 0) return null;

  final tvdb = ref.watch(animeTvdbDataSourceProvider);
  final artwork = await tvdb.getArtworkForMalId(malId);
  return artwork?.posterUrl;
});

final tvCarouselImageProvider = FutureProvider.family<String?, int>((ref, anilistId) async {
  final override = await ref.watch(userArtworkOverrideProvider(anilistId).future);
  if (override?.backdropUrl != null && override!.backdropUrl!.isNotEmpty) {
    return override.backdropUrl;
  }
  if (override?.bannerUrl != null && override!.bannerUrl!.isNotEmpty) {
    return override.bannerUrl;
  }

  final featured = await ref.watch(featuredAnimeProvider.future);
  final item = featured.firstWhere((e) => e is Map && e['id'] == anilistId, orElse: () => null);
  final malId = item?['mal_id'] as int? ?? 0;
  if (malId <= 0) return null;

  final tvdb = ref.watch(animeTvdbDataSourceProvider);
  final artwork = await tvdb.getArtworkForMalId(malId);
  return artwork?.carouselBackdropUrl ?? artwork?.posterUrl;
});

// ---------------------------------------------------------------------------
// Sequential progressive-loading stream providers for the featured carousel
// ---------------------------------------------------------------------------

/// Helper: streams a map of id → value for every item in [featuredAnimeProvider] sequentially.
Stream<Map<int, String?>> _fetchFeaturedMapStream(
  Ref ref,
  Future<String?> Function(int id) fetcher,
) async* {
  final featured = await ref.watch(featuredAnimeProvider.future);
  final result = <int, String?>{};

  final controller = StreamController<Map<int, String?>>();
  int remaining = 0;

  for (final item in featured) {
    if (item is! Map) continue;
    final id = item['id'] as int?;
    if (id == null) continue;

    remaining++;
    fetcher(id).then((value) {
      result[id] = value;
      if (!controller.isClosed) {
        controller.add(Map<int, String?>.from(result));
      }
      remaining--;
      if (remaining == 0 && !controller.isClosed) {
        controller.close();
      }
    }).catchError((_) {
      result[id] = null;
      if (!controller.isClosed) {
        controller.add(Map<int, String?>.from(result));
      }
      remaining--;
      if (remaining == 0 && !controller.isClosed) {
        controller.close();
      }
    });
  }

  if (remaining == 0) {
    yield const {};
  } else {
    yield* controller.stream;
  }
}

final featuredAnimeLogosProvider = StreamProvider<Map<int, String?>>((ref) {
  return _fetchFeaturedMapStream(ref, (id) => ref.read(tvLogoProvider(id).future));
});

final featuredAnimeBannersProvider = StreamProvider<Map<int, String?>>((ref) {
  return _fetchFeaturedMapStream(ref, (id) => ref.read(tvBannerProvider(id).future));
});

final featuredAnimePostersProvider = StreamProvider<Map<int, String?>>((ref) {
  return _fetchFeaturedMapStream(
    ref,
    (id) => ref.read(tvCarouselImageProvider(id).future),
  );
});
