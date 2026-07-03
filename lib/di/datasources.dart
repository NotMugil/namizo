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


