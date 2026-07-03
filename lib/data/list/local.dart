import 'package:drift/drift.dart';
import 'package:namizo/cache/dao/entries.dart';
import 'package:namizo/cache/database.dart';
import 'package:namizo/domain/list/entry.dart';

class ListLocalDataSource {
  final EntriesDao _dao;

  ListLocalDataSource(this._dao);

  Future<void> savePending(ListEntry entry) async {
    await _dao.savePendingSync(WatchlistSyncQueueCompanion(
      mediaId: Value(entry.mediaId),
      status: Value(entry.status.name),
      progress: Value(entry.progress),
      score: Value(entry.score),
      pendingSync: const Value(true),
    ));
  }

  Future<List<ListEntry>> getPending() async {
    final list = await _dao.getPendingSync();
    return list.map((d) => ListEntry(
      mediaId: d.mediaId,
      status: ListStatus.values.firstWhere((e) => e.name == d.status),
      progress: d.progress,
      score: d.score,
      pendingSync: d.pendingSync,
    )).toList();
  }

  Future<void> removePending(int mediaId) async {
    await _dao.removePendingSync(mediaId);
  }
}
