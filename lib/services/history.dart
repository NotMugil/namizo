import 'dart:convert';
import 'package:namizo/models/user/watch_history.dart';
import 'package:namizo/cache/database.dart';
import 'package:namizo/cache/dao/history.dart';

class WatchHistoryService {
  final HistoryDao _dao;

  WatchHistoryService(this._dao);

  // Maintain init signature for compatibility, no-op since Drift handles it
  Future<void> init() async {}

  Future<void> updateProgress({
    required int tmdbId,
    required String mediaType,
    required String title,
    String? posterPath,
    required int currentSeason,
    required int currentEpisode,
    required int totalSeasons,
    int? totalEpisodes,
    required Duration lastPosition,
    required Duration totalDuration,
  }) async {
    final key = '$tmdbId';
    final progressPercent = totalDuration.inSeconds > 0
        ? lastPosition.inSeconds / totalDuration.inSeconds
        : 0.0;

    WatchHistory history;
    final existingData = await _dao.getHistory(tmdbId);
    if (existingData != null) {
      final existing = _toModel(existingData);
      history = existing.copyWith(
        currentSeason: currentSeason,
        currentEpisode: currentEpisode,
        totalSeasons: totalSeasons,
        totalEpisodes: totalEpisodes,
        lastPositionSeconds: lastPosition.inSeconds,
        totalDurationSeconds: totalDuration.inSeconds,
        progressPercent: progressPercent,
        lastWatchedAt: DateTime.now(),
        isCompleted: progressPercent >= 0.95,
      );
    } else {
      history = WatchHistory(
        id: key,
        tmdbId: tmdbId,
        mediaType: mediaType,
        title: title,
        posterPath: posterPath,
        currentSeason: currentSeason,
        currentEpisode: currentEpisode,
        totalSeasons: totalSeasons,
        totalEpisodes: totalEpisodes,
        lastPositionSeconds: lastPosition.inSeconds,
        totalDurationSeconds: totalDuration.inSeconds,
        progressPercent: progressPercent,
        lastWatchedAt: DateTime.now(),
        createdAt: DateTime.now(),
        isCompleted: false,
        episodes: {},
      );
    }

    if (mediaType == 'tv') {
      final episodeKey = 's${currentSeason}e$currentEpisode';
      final episodeProgress = EpisodeProgress(
        season: currentSeason,
        episode: currentEpisode,
        lastPositionSeconds: lastPosition.inSeconds,
        totalDurationSeconds: totalDuration.inSeconds,
        isCompleted: progressPercent >= 0.95,
        watchedAt: DateTime.now(),
      );
      final updatedEpisodes = Map<String, EpisodeProgress>.from(history.episodes);
      updatedEpisodes[episodeKey] = episodeProgress;
      history = history.copyWith(episodes: updatedEpisodes);
    }

    await _dao.saveProgress(_toTableData(history));
  }

  Future<List<WatchHistory>> getAllHistory() async {
    final list = await _dao.getAllHistory();
    return list.map(_toModel).toList();
  }

  Future<List<WatchHistory>> getContinueWatching() async {
    final all = await getAllHistory();
    return all.where((h) => !h.isCompleted).take(10).toList();
  }

  Future<WatchHistory?> getHistory(int tmdbId) async {
    final data = await _dao.getHistory(tmdbId);
    if (data != null) {
      return _toModel(data);
    }
    return null;
  }

  Future<void> deleteHistory(int tmdbId) async {
    await _dao.deleteHistory(tmdbId);
  }

  Future<void> clearAllHistory() async {
    await _dao.clearAllHistory();
  }

  WatchHistory _toModel(WatchHistoryTableData data) {
    final episodesMap = jsonDecode(data.episodesJson) as Map<String, dynamic>;
    final episodes = episodesMap.map(
      (key, value) => MapEntry(
        key,
        EpisodeProgress.fromJson(Map<String, dynamic>.from(value as Map)),
      ),
    );
    return WatchHistory(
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

  WatchHistoryTableData _toTableData(WatchHistory model) {
    final episodesJson = jsonEncode(
      model.episodes.map((key, value) => MapEntry(key, value.toJson())),
    );
    return WatchHistoryTableData(
      id: model.id,
      tmdbId: model.tmdbId,
      mediaType: model.mediaType,
      title: model.title,
      posterPath: model.posterPath,
      currentSeason: model.currentSeason,
      currentEpisode: model.currentEpisode,
      totalSeasons: model.totalSeasons,
      totalEpisodes: model.totalEpisodes,
      lastPositionSeconds: model.lastPositionSeconds,
      totalDurationSeconds: model.totalDurationSeconds,
      progressPercent: model.progressPercent,
      lastWatchedAt: model.lastWatchedAt,
      createdAt: model.createdAt,
      isCompleted: model.isCompleted,
      episodesJson: episodesJson,
    );
  }
}
