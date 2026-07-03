import 'package:namizo/core/result.dart';
import 'package:namizo/core/failure.dart';
import 'package:namizo/domain/history/progress.dart';
import 'package:namizo/domain/history/repository.dart';
import 'local.dart';
import 'mapper.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  final HistoryLocalDataSource _local;

  HistoryRepositoryImpl(this._local);

  @override
  Future<Result<WatchProgress?, AppFailure>> getProgress(int tmdbId) async {
    try {
      final data = await _local.getHistory(tmdbId);
      if (data == null) return const Ok(null);
      return Ok(HistoryMapper.toEntity(data));
    } catch (e) {
      return Err(CacheFailure(
        message: 'Failed to read watch progress from database',
        originalException: e,
      ));
    }
  }

  @override
  Future<Result<void, AppFailure>> saveProgress(WatchProgress progress) async {
    try {
      final data = HistoryMapper.toTableData(progress);
      await _local.saveProgress(data);
      return const Ok(null);
    } catch (e) {
      return Err(CacheFailure(
        message: 'Failed to save watch progress to database',
        originalException: e,
      ));
    }
  }

  @override
  Future<Result<List<WatchProgress>, AppFailure>> getAllProgress() async {
    try {
      final list = await _local.getAllHistory();
      final entities = list.map(HistoryMapper.toEntity).toList();
      return Ok(entities);
    } catch (e) {
      return Err(CacheFailure(
        message: 'Failed to load watch progress list from database',
        originalException: e,
      ));
    }
  }

  @override
  Future<Result<List<WatchProgress>, AppFailure>> getContinueWatching() async {
    try {
      final list = await _local.getAllHistory();
      final entities = list
          .map(HistoryMapper.toEntity)
          .where((h) => !h.isCompleted)
          .take(10)
          .toList();
      return Ok(entities);
    } catch (e) {
      return Err(CacheFailure(
        message: 'Failed to load continue watching list from database',
        originalException: e,
      ));
    }
  }

  @override
  Future<Result<void, AppFailure>> deleteHistory(int tmdbId) async {
    try {
      await _local.deleteHistory(tmdbId);
      return const Ok(null);
    } catch (e) {
      return Err(CacheFailure(
        message: 'Failed to delete watch progress from database',
        originalException: e,
      ));
    }
  }

  @override
  Future<Result<void, AppFailure>> clearAllHistory() async {
    try {
      await _local.clearAllHistory();
      return const Ok(null);
    } catch (e) {
      return Err(CacheFailure(
        message: 'Failed to clear watch history from database',
        originalException: e,
      ));
    }
  }
}
