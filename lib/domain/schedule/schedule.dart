class AiringSchedule {
  final int showId;
  final String showName;
  final String? posterPath;
  final DateTime airDate;
  final int lastEpisode;
  final int? totalEpisodes;
  final double? score;

  const AiringSchedule({
    required this.showId,
    required this.showName,
    this.posterPath,
    required this.airDate,
    required this.lastEpisode,
    this.totalEpisodes,
    this.score,
  });

  String get totalEpisodesText =>
      totalEpisodes != null && totalEpisodes! > 0 ? '$totalEpisodes' : '?';
}
