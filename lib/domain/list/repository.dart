import 'entry.dart';

abstract class ListSyncRepository {
  Future<void> updateStatus(ListEntry entry);
  Future<List<ListEntry>> getPendingSyncEntries();
  Future<void> markAsSynced(int mediaId);
  Future<void> deletePendingSync(int mediaId);
}
