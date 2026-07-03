import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/services/anilist.dart';
import 'package:namizo/di/network.dart';

// AniList Service Providers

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
