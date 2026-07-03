import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/services/anilist.dart';
import 'package:namizo/di/network.dart';
import 'package:namizo/services/streaming.dart';
import 'package:namizo/services/history.dart';
import 'package:namizo/core/cache.dart';
import 'package:namizo/services/scrapers/animepahe_scraper.dart';
import 'package:namizo/cache/database.dart';
import 'package:namizo/cache/dao/anime.dart';
import 'package:namizo/cache/dao/entries.dart';
import 'package:namizo/cache/dao/history.dart';
import 'package:namizo/application/services/sync.dart';
import 'package:namizo/di/repositories.dart';
import 'package:namizo/di/datasources.dart';

// Database & DAO Providers
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

final historyDaoProvider = Provider<HistoryDao>((ref) {
  return ref.watch(appDatabaseProvider).historyDao;
});

final entriesDaoProvider = Provider<EntriesDao>((ref) {
  return ref.watch(appDatabaseProvider).entriesDao;
});

final animeDaoProvider = Provider<AnimeDao>((ref) {
  return ref.watch(appDatabaseProvider).animeDao;
});

// Cache service provider
final cacheServiceProvider = Provider((ref) {
  final cache = CacheService();
  // Note: init() must be called before use, handled in main.dart
  return cache;
});

// Service Providers

final aniListServiceProvider = Provider((ref) => AniListService(dio: ref.watch(aniListDioProvider)));

final aniListAccountRefreshProvider = StateProvider<int>((ref) => 0);

final aniListViewerProvider = FutureProvider<Map<String, dynamic>?>((ref) async {
  ref.watch(aniListAccountRefreshProvider);
  final service = ref.watch(aniListServiceProvider);
  return service.getViewerProfile();
});

final aniListActivitiesProvider = FutureProvider<List<Map<String, dynamic>>>(
  (ref) async {
    ref.watch(aniListAccountRefreshProvider);
    final service = ref.watch(aniListServiceProvider);
    return service.getViewerActivities();
  },
);

final aniListPlanningProvider = FutureProvider<List<Map<String, dynamic>>>(
  (ref) async {
    ref.watch(aniListAccountRefreshProvider);
    final service = ref.watch(aniListServiceProvider);
    return service.getViewerPlanningAnime();
  },
);

final aniListTrackedIdsProvider = FutureProvider<Set<int>>((ref) async {
  ref.watch(aniListAccountRefreshProvider);
  final service = ref.watch(aniListServiceProvider);
  return service.getViewerTrackedAnimeIds();
});

final aniListTrackedAnimeProvider = FutureProvider<List<Map<String, dynamic>>>(
  (ref) async {
    ref.watch(aniListAccountRefreshProvider);
    final service = ref.watch(aniListServiceProvider);
    return service.getViewerTrackedAnime();
  },
);
 
// Streaming service provider (anime direct + embed fallback)
final streamingServiceProvider = Provider((ref) {
  final scraper = ref.watch(animepaheScraperProvider);
  return StreamingService(scraper);
});

final watchHistoryServiceProvider = Provider((ref) {
  return WatchHistoryService(ref.watch(historyDaoProvider));
});

final syncServiceProvider = Provider<SyncService>((ref) {
  final service = SyncService(
    ref.watch(listSyncRepositoryProvider),
    ref.watch(listAniListDataSourceProvider),
  );
  // Warm up sync listener
  service.drainQueue();
  return service;
});

