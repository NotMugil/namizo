import 'dart:convert';
import 'package:namizo/cache/database.dart';
import 'package:namizo/domain/history/progress.dart';

class HistoryMapper {
  const HistoryMapper._();

  static WatchProgress toEntity(WatchHistoryTableData data) {
    final Map<String, dynamic> episodesMap =
        jsonDecode(data.episodesJson) as Map<String, dynamic>;
    final episodes = episodesMap.map(
      (key, value) => MapEntry(
        key,
        WatchEpisodeProgress(
          season: (value['season'] as num).toInt(),
          episode: (value['episode'] as num).toInt(),
          lastPositionSeconds: (value['lastPositionSeconds'] as num).toInt(),
          totalDurationSeconds: (value['totalDurationSeconds'] as num).toInt(),
          isCompleted: value['isCompleted'] as bool? ?? false,
          watchedAt: DateTime.parse(value['watchedAt'].toString()),
        ),
      ),
    );

    return WatchProgress(
      id: data.id,
      tmdbId: data.tmdbId,
      mediaType: data.mediaType,
      title: data.title,
      posterPath: data.posterPath,
      currentSeason: data.currentSeason,
      currentEpisode: data.currentEpisode,
      totalSeasons: data.totalSeasons,
      totalEpisodes: data.totalEpisodes,
      lastPositionSeconds: data.lastPositionSeconds,
      totalDurationSeconds: data.totalDurationSeconds,
      progressPercent: data.progressPercent,
      lastWatchedAt: data.lastWatchedAt,
      createdAt: data.createdAt,
      isCompleted: data.isCompleted,
      episodes: episodes,
    );
  }

  static WatchHistoryTableData toTableData(WatchProgress entity) {
    final episodesJson = jsonEncode(
      entity.episodes.map(
        (key, value) => MapEntry(key, {
          'season': value.season,
          'episode': value.episode,
          'lastPositionSeconds': value.lastPositionSeconds,
          'totalDurationSeconds': value.totalDurationSeconds,
          'isCompleted': value.isCompleted,
          'watchedAt': value.watchedAt.toIso8601String(),
        }),
      ),
    );

    return WatchHistoryTableData(
      id: entity.id,
      tmdbId: entity.tmdbId,
      mediaType: entity.mediaType,
      title: entity.title,
      posterPath: entity.posterPath,
      currentSeason: entity.currentSeason,
      currentEpisode: entity.currentEpisode,
      totalSeasons: entity.totalSeasons,
      totalEpisodes: entity.totalEpisodes,
      lastPositionSeconds: entity.lastPositionSeconds,
      totalDurationSeconds: entity.totalDurationSeconds,
      progressPercent: entity.progressPercent,
      lastWatchedAt: entity.lastWatchedAt,
      createdAt: entity.createdAt,
      isCompleted: entity.isCompleted,
      episodesJson: episodesJson,
    );
  }
}
