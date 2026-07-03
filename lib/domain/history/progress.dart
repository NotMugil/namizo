class WatchProgress {
  final String id;
  final int tmdbId;
  final String mediaType;
  final String title;
  final String? posterPath;
  final int currentSeason;
  final int currentEpisode;
  final int totalSeasons;
  final int? totalEpisodes;
  final int lastPositionSeconds;
  final int totalDurationSeconds;
  final double progressPercent;
  final DateTime lastWatchedAt;
  final DateTime createdAt;
  final bool isCompleted;
  final Map<String, WatchEpisodeProgress> episodes;

  const WatchProgress({
    required this.id,
    required this.tmdbId,
    required this.mediaType,
    required this.title,
    this.posterPath,
    required this.currentSeason,
    required this.currentEpisode,
    required this.totalSeasons,
    this.totalEpisodes,
    required this.lastPositionSeconds,
    required this.totalDurationSeconds,
    required this.progressPercent,
    required this.lastWatchedAt,
    required this.createdAt,
    required this.isCompleted,
    required this.episodes,
  });

  WatchProgress copyWith({
    String? id,
    int? tmdbId,
    String? mediaType,
    String? title,
    String? posterPath,
    int? currentSeason,
    int? currentEpisode,
    int? totalSeasons,
    int? totalEpisodes,
    int? lastPositionSeconds,
    int? totalDurationSeconds,
    double? progressPercent,
    DateTime? lastWatchedAt,
    DateTime? createdAt,
    bool? isCompleted,
    Map<String, WatchEpisodeProgress>? episodes,
  }) {
    return WatchProgress(
      id: id ?? this.id,
      tmdbId: tmdbId ?? this.tmdbId,
      mediaType: mediaType ?? this.mediaType,
      title: title ?? this.title,
      posterPath: posterPath ?? this.posterPath,
      currentSeason: currentSeason ?? this.currentSeason,
      currentEpisode: currentEpisode ?? this.currentEpisode,
      totalSeasons: totalSeasons ?? this.totalSeasons,
      totalEpisodes: totalEpisodes ?? this.totalEpisodes,
      lastPositionSeconds: lastPositionSeconds ?? this.lastPositionSeconds,
      totalDurationSeconds: totalDurationSeconds ?? this.totalDurationSeconds,
      progressPercent: progressPercent ?? this.progressPercent,
      lastWatchedAt: lastWatchedAt ?? this.lastWatchedAt,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
      episodes: episodes ?? this.episodes,
    );
  }
}

class WatchEpisodeProgress {
  final int season;
  final int episode;
  final int lastPositionSeconds;
  final int totalDurationSeconds;
  final bool isCompleted;
  final DateTime watchedAt;

  const WatchEpisodeProgress({
    required this.season,
    required this.episode,
    required this.lastPositionSeconds,
    required this.totalDurationSeconds,
    required this.isCompleted,
    required this.watchedAt,
  });
}
