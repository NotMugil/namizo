import 'package:namizo/core/result.dart';
import 'package:namizo/core/failure.dart';
import 'anime.dart';
import 'episode.dart';

abstract class AnimeRepository {
  Future<Result<Anime, AppFailure>> getAnimeDetails(int anilistId);
  Future<Result<List<Episode>, AppFailure>> getSeasonEpisodes({
    required int anilistId,
    required int seasonNumber,
  });
  Future<Result<List<Anime>, AppFailure>> searchAnime({
    required String query,
    required int page,
    String? language,
    String? sortBy,
  });
  Future<Result<List<Anime>, AppFailure>> browseAnime({
    required int page,
    String? language,
    String? sortBy,
    String? season,
    int? startYear,
    List<String>? genreLabels,
  });
  Future<Result<List<Anime>, AppFailure>> getRelatedAnime(int anilistId);
  Future<Result<List<Anime>, AppFailure>> getSimilarAnime(int anilistId);
}
