import 'package:namizo/core/result.dart';
import 'package:namizo/core/failure.dart';
import 'progress.dart';

abstract class HistoryRepository {
  Future<Result<WatchProgress?, AppFailure>> getProgress(int tmdbId);
  Future<Result<void, AppFailure>> saveProgress(WatchProgress progress);
  Future<Result<List<WatchProgress>, AppFailure>> getAllProgress();
  Future<Result<List<WatchProgress>, AppFailure>> getContinueWatching();
  Future<Result<void, AppFailure>> deleteHistory(int tmdbId);
  Future<Result<void, AppFailure>> clearAllHistory();
}
