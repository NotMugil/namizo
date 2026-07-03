import 'package:namizo/domain/anime/anime.dart';
import 'package:namizo/domain/anime/episode.dart';
import 'package:namizo/models/media/season_info.dart' as legacy;

class AnimeMapper {
  const AnimeMapper._();

  static Anime toAnimeEntity({
    required Map<String, dynamic> aniListMap,
    int? tvdbId,
    int? tvdbSeason,
    legacy.SeriesInfo? tvdbSeriesInfo,
    dynamic tvdbArtwork,
  }) {
    final anilistId = aniListMap['id'] as int?;
    if (anilistId == null) {
      throw StateError('AniList response missing required id field');
    }
    final malId = aniListMap['idMal'] as int?;

    final titleMap = aniListMap['title'] as Map?;
    final title = titleMap?['english']?.toString()
        ?? titleMap?['userPreferred']?.toString()
        ?? titleMap?['romaji']?.toString()
        ?? 'Unknown';
    final englishTitle = titleMap?['english']?.toString();
    final romajiTitle = titleMap?['romaji']?.toString();

    final coverImage = aniListMap['coverImage'] as Map?;
    String? posterPath = coverImage?['large']?.toString();
    String? backdropPath = aniListMap['bannerImage']?.toString();
    String? bannerPath = backdropPath;
    String? carouselPath;
    String? logoPath;

    final startDate = aniListMap['startDate'] as Map?;
    final releaseDate = _formatFuzzyDate(startDate);

    final voteAverage = (aniListMap['averageScore'] as num?)?.toDouble() != null
        ? (aniListMap['averageScore'] as num).toDouble() / 10.0
        : null;
    final synopsis = aniListMap['description']?.toString();

    final trailerMap = aniListMap['trailer'] as Map?;
    final trailerUrl = _buildTrailerUrl(trailerMap);

    final genresRaw = aniListMap['genres'] as List? ?? [];
    final genres = genresRaw.map((g) => g.toString()).where((g) => g.isNotEmpty).toList();

    final seasons = <SeasonInfoEntity>[];
    int numberOfSeasons = 1;
    if (tvdbSeriesInfo != null) {
      numberOfSeasons = tvdbSeriesInfo.numberOfSeasons;
      for (final s in tvdbSeriesInfo.seasons) {
        seasons.add(SeasonInfoEntity(
          id: s.id,
          name: s.name,
          seasonNumber: s.seasonNumber,
          episodeCount: s.episodeCount,
          airDate: s.airDate,
          posterPath: s.posterPath,
        ));
      }
    } else {
      final epsCount = aniListMap['episodes'] as int? ?? 1;
      seasons.add(SeasonInfoEntity(
        id: anilistId,
        name: 'Season 1',
        seasonNumber: 1,
        episodeCount: epsCount,
        airDate: releaseDate,
        posterPath: posterPath,
      ));
    }

    if (tvdbArtwork != null) {
      try {
        final poster = tvdbArtwork.posterUrl as String?;
        final banner = tvdbArtwork.bannerUrl as String?;
        final carousel = tvdbArtwork.carouselBackdropUrl as String?;
        final logo = tvdbArtwork.logoUrl as String?;
        if (poster != null && poster.isNotEmpty) posterPath = poster;
        if (banner != null && banner.isNotEmpty) {
          bannerPath = banner;
          backdropPath = banner;
        }
        if (carousel != null && carousel.isNotEmpty) carouselPath = carousel;
        if (logo != null && logo.isNotEmpty) logoPath = logo;
      } catch (_) {}
    }

    return Anime(
      id: anilistId,
      malId: malId,
      title: title,
      englishTitle: englishTitle,
      romajiTitle: romajiTitle,
      synopsis: synopsis,
      posterPath: posterPath,
      backdropPath: backdropPath,
      bannerPath: bannerPath,
      carouselPath: carouselPath,
      logoPath: logoPath,
      genres: genres,
      status: aniListMap['status']?.toString(),
      releaseDate: releaseDate,
      firstAirDate: releaseDate,
      voteAverage: voteAverage,
      trailerUrl: trailerUrl,
      adult: aniListMap['isAdult'] as bool? ?? false,
      tvdbId: tvdbId,
      tvdbSeason: tvdbSeason ?? 1,
      numberOfSeasons: numberOfSeasons,
      seasons: seasons,
    );
  }

  static String? _formatFuzzyDate(Map? d) {
    if (d == null) return null;
    final y = d['year'], m = d['month'], day = d['day'];
    if (y == null) return null;
    return '$y-${(m ?? 1).toString().padLeft(2, '0')}-${(day ?? 1).toString().padLeft(2, '0')}';
  }

  static String? _buildTrailerUrl(Map? trailer) {
    if (trailer == null) return null;
    final id = trailer['id']?.toString();
    final site = trailer['site']?.toString();
    if (id == null || site == null) return null;
    if (site.toLowerCase() == 'youtube') return 'https://www.youtube.com/watch?v=$id';
    return null;
  }

  static Episode toEpisodeEntity(legacy.EpisodeData legacyEp) {
    return Episode(
      episodeNumber: legacyEp.episodeNumber,
      episodeName: legacyEp.episodeName,
      overview: legacyEp.overview,
      stillPath: legacyEp.stillPath,
      voteAverage: legacyEp.voteAverage,
      runtime: legacyEp.runtime,
      airDate: legacyEp.airDate,
    );
  }
}
