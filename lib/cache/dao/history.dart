import 'package:drift/drift.dart';
import '../database.dart';
import '../tables/history.dart';

part 'history.g.dart';

@DriftAccessor(tables: [WatchHistories])
class HistoryDao extends DatabaseAccessor<AppDatabase> with _$HistoryDaoMixin {
  HistoryDao(AppDatabase db) : super(db);

  Future<List<WatchHistoryTableData>> getAllHistory() {
    return (select(watchHistories)
          ..orderBy([(t) => OrderingTerm(expression: t.lastWatchedAt, mode: OrderingMode.desc)]))
        .get();
  }

  Future<WatchHistoryTableData?> getHistory(int tmdbId) {
    return (select(watchHistories)..where((t) => t.tmdbId.equals(tmdbId))).getSingleOrNull();
  }

  Future<void> saveProgress(WatchHistoryTableData data) {
    return into(watchHistories).insertOnConflictUpdate(data);
  }

  Future<void> deleteHistory(int tmdbId) {
    return (delete(watchHistories)..where((t) => t.tmdbId.equals(tmdbId))).go();
  }

  Future<void> clearAllHistory() {
    return delete(watchHistories).go();
  }
}
