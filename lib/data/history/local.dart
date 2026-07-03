import 'package:namizo/cache/dao/history.dart';
import 'package:namizo/cache/database.dart';

class HistoryLocalDataSource {
  final HistoryDao _dao;

  HistoryLocalDataSource(this._dao);

  Future<List<WatchHistoryTableData>> getAllHistory() => _dao.getAllHistory();

  Future<WatchHistoryTableData?> getHistory(int tmdbId) => _dao.getHistory(tmdbId);

  Future<void> saveProgress(WatchHistoryTableData data) => _dao.saveProgress(data);

  Future<void> deleteHistory(int tmdbId) => _dao.deleteHistory(tmdbId);

  Future<void> clearAllHistory() => _dao.clearAllHistory();
}
