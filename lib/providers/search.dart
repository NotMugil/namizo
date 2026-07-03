import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/models/media/search_result.dart';
import 'package:namizo/providers/services.dart';
import 'package:namizo/providers/settings.dart';
import 'package:namizo/di/repositories.dart';


// Search query state
final searchQueryProvider = StateProvider<String>((ref) => '');

// Current page for pagination
final searchPageProvider = StateProvider<int>((ref) => 1);

// Language filter (null = all languages)
final searchLanguageFilterProvider = StateProvider<String?>((ref) => null);

// Sort option ('relevance', 'popularity', 'rating', 'year', 'title')
final searchSortProvider = StateProvider<String>((ref) => 'relevance');

// All accumulated search results (for pagination)
final accumulatedSearchResultsProvider = StateProvider<List<SearchResult>>(
  (ref) => [],
);

// Total pages and results info
final searchMetadataProvider =
    StateProvider<({int totalPages, int totalResults})>((ref) {
      return (totalPages: 0, totalResults: 0);
    });

// Search results provider with pagination
final searchResultsProvider = FutureProvider<SearchResults>((ref) async {
  final query = ref.watch(searchQueryProvider).trim();
  final page = ref.watch(searchPageProvider);
  final language = ref.watch(searchLanguageFilterProvider);
  final sortBy = ref.watch(searchSortProvider);
  final hideAdultContent = ref.watch(hideAdultContentProvider);
  final repository = ref.watch(animeRepositoryProvider);
  final normalizedSort = sortBy == 'relevance' ? null : sortBy;

  List<dynamic> animeList = [];
  try {
    final result = query.isEmpty
        ? await repository.browseAnime(
            page: page,
            language: language,
            sortBy: normalizedSort,
          )
        : await repository.searchAnime(
            query: query,
            page: page,
            language: language,
            sortBy: normalizedSort,
          );
    animeList = result.fold((list) => list, (fail) => []);
  } catch (_) {}

  final filteredResults = hideAdultContent
      ? animeList.where((item) => !item.adult).toList()
      : animeList;

  final enrichedResults = filteredResults
      .map((item) {
        return SearchResult(
          id: item.id,
          title: item.title,
          name: item.title,
          posterPath: item.posterPath,
          backdropPath: item.backdropPath,
          mediaType: 'tv',
          releaseDate: item.releaseDate,
          firstAirDate: item.firstAirDate,
          voteAverage: item.voteAverage,
          overview: item.overview,
          adult: item.adult,
        );
      })
      .toList();

  final totalPages = animeList.length < 25 ? page : page + 1;
  final totalResults = page * 25 + (animeList.length < 25 ? 0 : 25);
  final results = SearchResults(
    page: page,
    results: enrichedResults,
    totalPages: totalPages,
    totalResults: totalResults,
  );

  // Update metadata
  ref.read(searchMetadataProvider.notifier).state = (
    totalPages: results.totalPages,
    totalResults: results.totalResults,
  );

  // Accumulate results for infinite scroll
  if (page == 1) {
    ref.read(accumulatedSearchResultsProvider.notifier).state = enrichedResults;
  } else {
    final accumulated = ref.read(accumulatedSearchResultsProvider);
    ref.read(accumulatedSearchResultsProvider.notifier).state = _dedupeById([
      ...accumulated,
      ...enrichedResults,
    ]);
  }

  final accumulated = ref.read(accumulatedSearchResultsProvider);
  return SearchResults(
    page: page,
    results: accumulated,
    totalPages: results.totalPages,
    totalResults: results.totalResults,
  );
});

List<SearchResult> _dedupeById(List<SearchResult> input) {
  final seen = <int>{};
  final out = <SearchResult>[];
  for (final item in input) {
    if (!seen.add(item.id)) continue;
    out.add(item);
  }
  return out;
}
