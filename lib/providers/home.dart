import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/providers/services.dart';
import 'package:namizo/providers/settings.dart';
import 'package:namizo/di/repositories.dart';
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
  final deduped = _dedupeRowItems(
    _applyAdultFilter(items, hideAdult),
  );

  final candidates = deduped.where((item) {
    if (item is! Map) return false;
    final poster = item['poster_path']?.toString();
    return poster != null && poster.isNotEmpty;
  }).toList();

  final candidateDetails = await Future.wait(
    candidates.map((item) async {
      final id = item['id'] as int?;
      if (id == null) return null;
      try {
        final posterFuture = ref.read(tvCarouselImageProvider(id).future);
        final logoFuture = ref.read(tvLogoProvider(id).future);
        final posterUrl = await posterFuture;
        final logoUrl = await logoFuture;
        if (posterUrl != null && posterUrl.trim().isNotEmpty) {
          return {
            'item': item,
            'hasLogo': logoUrl != null && logoUrl.trim().isNotEmpty,
          };
        }
      } catch (_) {}
      return null;
    }),
  );

  final validResults = candidateDetails.whereType<Map<String, dynamic>>().toList();

  final List<Map<String, dynamic>> withLogo = [];
  final List<Map<String, dynamic>> withoutLogo = [];

  for (final res in validResults) {
    final item = res['item'] as Map<String, dynamic>;
    final hasLogo = res['hasLogo'] as bool;
    if (hasLogo) {
      withLogo.add(item);
    } else {
      withoutLogo.add(item);
    }
  }

  return [...withLogo, ...withoutLogo].take(10).toList();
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

// ---------------------------------------------------------------------------
// Per-item metadata providers (logo, banner, poster, carousel)
// ---------------------------------------------------------------------------

final tvLogoProvider = FutureProvider.family<String?, int>((ref, id) async {
  final result = await ref.watch(animeRepositoryProvider).getAnimeDetails(id);
  return result.fold((anime) => anime.logoPath, (fail) => null);
});

final tvBannerProvider = FutureProvider.family<String?, int>((ref, id) async {
  final result = await ref.watch(animeRepositoryProvider).getAnimeDetails(id);
  return result.fold((anime) => anime.bannerPath ?? anime.backdropPath, (fail) => null);
});

final tvPosterProvider = FutureProvider.family<String?, int>((ref, id) async {
  final result = await ref.watch(animeRepositoryProvider).getAnimeDetails(id);
  return result.fold((anime) => anime.posterPath, (fail) => null);
});

final tvCarouselImageProvider = FutureProvider.family<String?, int>((
  ref,
  id,
) async {
  final result = await ref.watch(animeRepositoryProvider).getAnimeDetails(id);
  return result.fold((anime) => anime.carouselPath ?? anime.posterPath, (fail) => null);
});

// ---------------------------------------------------------------------------
// Eager bulk-fetch providers for the featured carousel
// ---------------------------------------------------------------------------

/// Helper: fetches a map of id → value for every item in [featuredAnimeProvider].
Future<Map<int, String?>> _fetchFeaturedMap(
  Ref ref,
  Future<String?> Function(int id) fetcher,
) async {
  final featured = await ref.watch(featuredAnimeProvider.future);
  final result = <int, String?>{};
  await Future.wait([
    for (final item in featured)
      () async {
        if (item is! Map) return;
        final id = item['id'] as int?;
        if (id == null) return;
        result[id] = await fetcher(id);
      }(),
  ]);
  return result;
}

final featuredAnimeLogosProvider = FutureProvider<Map<int, String?>>((
  ref,
) async {
  return _fetchFeaturedMap(ref, (id) => ref.watch(tvLogoProvider(id).future));
});

final featuredAnimeBannersProvider = FutureProvider<Map<int, String?>>((
  ref,
) async {
  return _fetchFeaturedMap(ref, (id) => ref.watch(tvBannerProvider(id).future));
});

final featuredAnimePostersProvider = FutureProvider<Map<int, String?>>((
  ref,
) async {
  return _fetchFeaturedMap(
    ref,
    (id) => ref.watch(tvCarouselImageProvider(id).future),
  );
});
