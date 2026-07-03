import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:namizo/domain/list/repository.dart';
import 'package:namizo/data/list/anilist.dart';

class SyncService {
  final ListSyncRepository _repository;
  final ListAniListDataSource _remote;

  SyncService(this._repository, this._remote) {
    Connectivity().onConnectivityChanged.listen((results) {
      if (results.isNotEmpty && !results.contains(ConnectivityResult.none)) {
        drainQueue();
      }
    });
  }

  Future<void> drainQueue() async {
    final pending = await _repository.getPendingSyncEntries();
    for (final entry in pending) {
      final success = await _remote.saveMediaListEntry(entry);
      if (success) {
        await _repository.markAsSynced(entry.mediaId);
      }
    }
  }
}
