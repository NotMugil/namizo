import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/domain/history/progress.dart';
import 'package:namizo/domain/history/repository.dart';
import 'package:namizo/di/repositories.dart';

final watchHistoryProvider = FutureProvider<List<WatchProgress>>((ref) async {
  final repository = ref.watch(historyRepositoryProvider);
  final result = await repository.getAllProgress();
  return result.fold(
    (list) => list,
    (failure) => throw failure,
  );
});

final continueWatchingProvider = FutureProvider<List<WatchProgress>>((ref) async {
  final repository = ref.watch(historyRepositoryProvider);
  final result = await repository.getContinueWatching();
  return result.fold(
    (list) => list,
    (failure) => throw failure,
  );
});

final mediaHistoryProvider =
    FutureProvider.family<WatchProgress?, int>((ref, tmdbId) async {
  final repository = ref.watch(historyRepositoryProvider);
  final result = await repository.getProgress(tmdbId);
  return result.fold(
    (progress) => progress,
    (failure) => throw failure,
  );
});

final watchHistoryControllerProvider = Provider((ref) {
  final repository = ref.watch(historyRepositoryProvider);
  return WatchHistoryController(ref, repository);
});

class WatchHistoryController {
  final Ref _ref;
  final HistoryRepository _repository;

  WatchHistoryController(this._ref, this._repository);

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

    final existingResult = await _repository.getProgress(tmdbId);
    WatchProgress history;
    final existing = existingResult.fold((val) => val, (_) => null);

    if (existing != null) {
      history = WatchProgress(
        id: existing.id,
        tmdbId: existing.tmdbId,
        mediaType: existing.mediaType,
        title: existing.title,
        posterPath: existing.posterPath,
        currentSeason: currentSeason,
        currentEpisode: currentEpisode,
        totalSeasons: totalSeasons,
        totalEpisodes: totalEpisodes,
        lastPositionSeconds: lastPosition.inSeconds,
        totalDurationSeconds: totalDuration.inSeconds,
        progressPercent: progressPercent,
        lastWatchedAt: DateTime.now(),
        createdAt: existing.createdAt,
        isCompleted: progressPercent >= 0.95,
        episodes: existing.episodes,
      );
    } else {
      history = WatchProgress(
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
      final episodeProgress = WatchEpisodeProgress(
        season: currentSeason,
        episode: currentEpisode,
        lastPositionSeconds: lastPosition.inSeconds,
        totalDurationSeconds: totalDuration.inSeconds,
        isCompleted: progressPercent >= 0.95,
        watchedAt: DateTime.now(),
      );
      final updatedEpisodes = Map<String, WatchEpisodeProgress>.from(history.episodes);
      updatedEpisodes[episodeKey] = episodeProgress;
      history = history.copyWith(episodes: updatedEpisodes);
    }

    await _repository.saveProgress(history);
    
    _ref.invalidate(watchHistoryProvider);
    _ref.invalidate(continueWatchingProvider);
    _ref.invalidate(mediaHistoryProvider(tmdbId));
  }

  Future<void> deleteHistory(int tmdbId) async {
    await _repository.deleteHistory(tmdbId);
    _ref.invalidate(watchHistoryProvider);
    _ref.invalidate(continueWatchingProvider);
    _ref.invalidate(mediaHistoryProvider(tmdbId));
  }

  Future<void> clearAllHistory() async {
    await _repository.clearAllHistory();
    _ref.invalidate(watchHistoryProvider);
    _ref.invalidate(continueWatchingProvider);
  }
}
