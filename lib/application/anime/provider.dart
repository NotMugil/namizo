import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/domain/anime/anime.dart';
import 'package:namizo/domain/anime/episode.dart';
import 'package:namizo/domain/anime/repository.dart';
import 'package:namizo/di/repositories.dart';

final animeDetailsProvider = FutureProvider.family<Anime, int>((ref, anilistId) async {
  final repository = ref.watch(animeRepositoryProvider);
  final result = await repository.getAnimeDetails(anilistId);
  return result.fold(
    (anime) => anime,
    (failure) => throw failure,
  );
});

final seasonEpisodesProvider =
    FutureProvider.family<List<Episode>, ({int anilistId, int seasonNumber})>((ref, params) async {
  final repository = ref.watch(animeRepositoryProvider);
  final result = await repository.getSeasonEpisodes(
    anilistId: params.anilistId,
    seasonNumber: params.seasonNumber,
  );
  return result.fold(
    (episodes) => episodes,
    (failure) => throw failure,
  );
});

final relatedAnimeProvider = FutureProvider.family<List<Anime>, int>((ref, anilistId) async {
  final repository = ref.watch(animeRepositoryProvider);
  final result = await repository.getRelatedAnime(anilistId);
  return result.fold(
    (list) => list,
    (failure) => throw failure,
  );
});

final similarAnimeProvider = FutureProvider.family<List<Anime>, int>((ref, anilistId) async {
  final repository = ref.watch(animeRepositoryProvider);
  final result = await repository.getSimilarAnime(anilistId);
  return result.fold(
    (list) => list,
    (failure) => throw failure,
  );
});
