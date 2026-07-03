import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/data/history/local.dart';
import 'package:namizo/data/schedule/anilist.dart';
import 'package:namizo/data/anime/anilist.dart';
import 'package:namizo/data/anime/tvdb.dart';
import 'package:namizo/data/anime/mapping.dart';
import 'package:namizo/data/anime/local.dart';
import 'package:namizo/data/auth/tokens.dart';
import 'package:namizo/data/list/anilist.dart';
import 'package:namizo/data/list/local.dart';
import 'package:namizo/data/player/providers/animepahe/mapping.dart';
import 'package:namizo/data/player/providers/animepahe/datasource.dart';
import 'package:namizo/data/player/providers/animepahe/provider.dart';
import 'package:namizo/services/cloudflare_bypass_service.dart';
import 'package:namizo/providers/services.dart';
import 'network.dart';

final historyLocalDataSourceProvider = Provider<HistoryLocalDataSource>((ref) {
  return HistoryLocalDataSource(ref.watch(historyDaoProvider));
});

final scheduleAniListDataSourceProvider = Provider<ScheduleAniListDataSource>((ref) {
  return ScheduleAniListDataSource(ref.watch(aniListDioProvider));
});

final animeAniListDataSourceProvider = Provider<AnimeAniListDataSource>((ref) {
  return AnimeAniListDataSource(ref.watch(aniListDioProvider));
});

final animeTvdbDataSourceProvider = Provider<AnimeTvdbDataSource>((ref) {
  return AnimeTvdbDataSource(
    ref.watch(cacheServiceProvider),
    ref.watch(animeAniListDataSourceProvider),
    ref.watch(animeDaoProvider),
  );
});

final animeMappingDataSourceProvider = Provider<AnimeMappingDataSource>((ref) {
  return AnimeMappingDataSource(
    ref.watch(animeDaoProvider),
    ref.watch(aniListDioProvider),
  );
});

final animeLocalDataSourceProvider = Provider<AnimeLocalDataSource>((ref) {
  return AnimeLocalDataSource(ref.watch(animeDaoProvider));
});

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return TokenStorage();
});

final listAniListDataSourceProvider = Provider<ListAniListDataSource>((ref) {
  return ListAniListDataSource(ref.watch(aniListDioProvider));
});

final listLocalDataSourceProvider = Provider<ListLocalDataSource>((ref) {
  return ListLocalDataSource(ref.watch(entriesDaoProvider));
});

// ── Player datasources ──────────────────────────────────────────────────────

final _animepaheMappingDataSourceProvider =
    Provider<AnimepaheMappingDataSource>((ref) {
  return AnimepaheMappingDataSource(
    ref.watch(playerDaoProvider),
    ref.watch(cloudflareBypassProvider),
  );
});

final _animepaheDataSourceProvider = Provider<AnimepaheDataSource>((ref) {
  return AnimepaheDataSource(ref.watch(cloudflareBypassProvider));
});

/// The Animepahe [StreamingProvider] — inject into [playerRepositoryProvider].
/// To add a new source (e.g. Kite), create its provider analogously and add it
/// to the list in [di/repositories.dart].
final animepaheStreamingProviderProvider =
    Provider<AnimepaheStreamingProvider>((ref) {
  return AnimepaheStreamingProvider(
    ref.watch(_animepaheMappingDataSourceProvider),
    ref.watch(_animepaheDataSourceProvider),
  );
});
