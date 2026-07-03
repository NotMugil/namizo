import 'package:drift/drift.dart';
import '../database.dart';
import '../tables/entries.dart';
import '../tables/new_episodes.dart';

part 'entries.g.dart';

@DriftAccessor(tables: [WatchlistItems, NewEpisodes, WatchlistSyncQueue])
class EntriesDao extends DatabaseAccessor<AppDatabase> with _$EntriesDaoMixin {
  EntriesDao(AppDatabase db) : super(db);

  // Watchlist Items
  Future<List<WatchlistItemTableData>> getAllItems() {
    return (select(watchlistItems)
          ..orderBy([(t) => OrderingTerm(expression: t.addedAt, mode: OrderingMode.desc)]))
        .get();
  }

  Future<bool> isInWatchlist(int id) async {
    final item = await (select(watchlistItems)..where((t) => t.id.equals(id))).getSingleOrNull();
    return item != null;
  }

  Future<void> addToWatchlist(WatchlistItemTableData data) {
    return into(watchlistItems).insertOnConflictUpdate(data);
  }

  Future<void> removeFromWatchlist(int id) {
    return (delete(watchlistItems)..where((t) => t.id.equals(id))).go();
  }

  Future<void> clearAllWatchlist() {
    return delete(watchlistItems).go();
  }

  // New Episodes
  Future<List<NewEpisodeTableData>> getAllNewEpisodes() {
    return (select(newEpisodes)
          ..orderBy([(t) => OrderingTerm(expression: t.detectedAt, mode: OrderingMode.desc)]))
        .get();
  }

  Future<NewEpisodeTableData?> getNewEpisode(String key) {
    return (select(newEpisodes)..where((t) => t.key.equals(key))).getSingleOrNull();
  }

  Future<void> addNewEpisode(NewEpisodeTableData data) {
    return into(newEpisodes).insertOnConflictUpdate(data);
  }

  Future<void> deleteNewEpisode(String key) {
    return (delete(newEpisodes)..where((t) => t.key.equals(key))).go();
  }

  Future<void> clearAllNewEpisodes() {
    return delete(newEpisodes).go();
  }

  // Watchlist Sync Queue
  Future<List<WatchlistSyncQueueData>> getPendingSync() {
    return (select(watchlistSyncQueue)
          ..where((t) => t.pendingSync.equals(true)))
        .get();
  }

  Future<void> savePendingSync(WatchlistSyncQueueCompanion companion) {
    return into(watchlistSyncQueue).insertOnConflictUpdate(companion);
  }

  Future<void> removePendingSync(int mediaId) {
    return (delete(watchlistSyncQueue)..where((t) => t.mediaId.equals(mediaId))).go();
  }
}
