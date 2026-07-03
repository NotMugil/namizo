import 'package:namizo/domain/list/entry.dart';
import 'package:namizo/domain/list/repository.dart';
import 'local.dart';
import 'anilist.dart';

class ListSyncRepositoryImpl implements ListSyncRepository {
  final ListLocalDataSource _local;
  final ListAniListDataSource _remote;

  ListSyncRepositoryImpl(this._local, this._remote);

  @override
  Future<void> updateStatus(ListEntry entry) async {
    // Write optimistically to local cache first
    await _local.savePending(entry);
    
    // Attempt remote sync in background, catching failures silently
    _remote.saveMediaListEntry(entry).then((success) async {
      if (success) {
        await _local.removePending(entry.mediaId);
      }
    });
  }

  @override
  Future<List<ListEntry>> getPendingSyncEntries() => _local.getPending();

  @override
  Future<void> markAsSynced(int mediaId) => _local.removePending(mediaId);

  @override
  Future<void> deletePendingSync(int mediaId) => _local.removePending(mediaId);
}
