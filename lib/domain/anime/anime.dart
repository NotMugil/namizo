class Anime {
  // Source: AniList
  final int id;
  // Source: AniList
  final int? malId;
  // Source: AniList
  final String title;
  // Source: AniList
  final String? englishTitle;
  // Source: AniList
  final String? romajiTitle;
  // Source: AniList
  final String? synopsis;
  // Source: AniList / TVDB
  final String? posterPath;
  // Source: AniList / TVDB
  final String? backdropPath;
  // Source: TVDB
  final String? bannerPath;
  // Source: TVDB
  final String? carouselPath;
  // Source: TVDB
  final String? logoPath;
  // Source: AniList
  final List<String> genres;
  // Source: AniList
  final String? status;
  // Source: AniList
  final String? releaseDate;
  // Source: AniList
  final String? firstAirDate;
  // Source: AniList
  final double? voteAverage;
  // Source: AniList
  final String? trailerUrl;
  // Source: AniList
  final bool adult;
  // Source: Mapping (ARM/Static/Local)
  final int? tvdbId;
  // Source: Mapping
  final int tvdbSeason;
  // Source: TVDB
  final int numberOfSeasons;
  // Source: TVDB
  final List<SeasonInfoEntity> seasons;

  String get name => title;
  String? get overview => synopsis;
  String get mediaType => 'tv';

  const Anime({
    required this.id,
    this.malId,
    required this.title,
    this.englishTitle,
    this.romajiTitle,
    this.synopsis,
    this.posterPath,
    this.backdropPath,
    this.bannerPath,
    this.carouselPath,
    this.logoPath,
    required this.genres,
    this.status,
    this.releaseDate,
    this.firstAirDate,
    this.voteAverage,
    this.trailerUrl,
    required this.adult,
    this.tvdbId,
    required this.tvdbSeason,
    required this.numberOfSeasons,
    required this.seasons,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'malId': malId,
      'title': title,
      'englishTitle': englishTitle,
      'romajiTitle': romajiTitle,
      'synopsis': synopsis,
      'posterPath': posterPath,
      'backdropPath': backdropPath,
      'bannerPath': bannerPath,
      'carouselPath': carouselPath,
      'logoPath': logoPath,
      'genres': genres,
      'status': status,
      'releaseDate': releaseDate,
      'firstAirDate': firstAirDate,
      'voteAverage': voteAverage,
      'trailerUrl': trailerUrl,
      'adult': adult,
      'tvdbId': tvdbId,
      'tvdbSeason': tvdbSeason,
      'numberOfSeasons': numberOfSeasons,
      'seasons': seasons.map((s) => s.toJson()).toList(),
    };
  }

  factory Anime.fromJson(Map<String, dynamic> json) {
    return Anime(
      id: json['id'] as int,
      malId: json['malId'] as int?,
      title: json['title'] as String,
      englishTitle: json['englishTitle'] as String?,
      romajiTitle: json['romajiTitle'] as String?,
      synopsis: json['synopsis'] as String?,
      posterPath: json['posterPath'] as String?,
      backdropPath: json['backdropPath'] as String?,
      bannerPath: json['bannerPath'] as String?,
      carouselPath: json['carouselPath'] as String?,
      logoPath: json['logoPath'] as String?,
      genres: List<String>.from(json['genres'] as List),
      status: json['status'] as String?,
      releaseDate: json['releaseDate'] as String?,
      firstAirDate: json['firstAirDate'] as String?,
      voteAverage: (json['voteAverage'] as num?)?.toDouble(),
      trailerUrl: json['trailerUrl'] as String?,
      adult: json['adult'] as bool? ?? false,
      tvdbId: json['tvdbId'] as int?,
      tvdbSeason: json['tvdbSeason'] as int? ?? 1,
      numberOfSeasons: json['numberOfSeasons'] as int? ?? 1,
      seasons: (json['seasons'] as List? ?? [])
          .map((s) => SeasonInfoEntity.fromJson(s as Map<String, dynamic>))
          .toList(),
    );
  }
}

class SeasonInfoEntity {
  final int id;
  final String name;
  final int seasonNumber;
  final int episodeCount;
  final String? airDate;
  final String? posterPath;

  const SeasonInfoEntity({
    required this.id,
    required this.name,
    required this.seasonNumber,
    required this.episodeCount,
    this.airDate,
    this.posterPath,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'seasonNumber': seasonNumber,
      'episodeCount': episodeCount,
      'airDate': airDate,
      'posterPath': posterPath,
    };
  }

  factory SeasonInfoEntity.fromJson(Map<String, dynamic> json) {
    return SeasonInfoEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      seasonNumber: json['seasonNumber'] as int,
      episodeCount: json['episodeCount'] as int,
      airDate: json['airDate'] as String?,
      posterPath: json['posterPath'] as String?,
    );
  }
}
