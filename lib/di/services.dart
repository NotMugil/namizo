import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/core/cache.dart';
import 'package:namizo/application/services/sync.dart';
import 'package:namizo/services/history.dart';
import 'package:namizo/di/repositories.dart';
import 'package:namizo/di/datasources.dart';
import 'package:namizo/di/database.dart';

/// Cache service provider.
final cacheServiceProvider = Provider((ref) {
  final cache = CacheService();
  return cache;
});

/// Watch history service provider.
final watchHistoryServiceProvider = Provider((ref) {
  return WatchHistoryService(ref.watch(historyDaoProvider));
});

/// Synchronization service provider.
final syncServiceProvider = Provider<SyncService>((ref) {
  final service = SyncService(
    ref.watch(listSyncRepositoryProvider),
    ref.watch(listAniListDataSourceProvider),
  );
  // Warm up sync listener
  service.drainQueue();
  return service;
});
