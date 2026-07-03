import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/domain/history/repository.dart';
import 'package:namizo/data/history/repository.dart';
import 'package:namizo/domain/schedule/repository.dart';
import 'package:namizo/data/schedule/repository.dart';
import 'package:namizo/domain/anime/repository.dart';
import 'package:namizo/data/anime/repository.dart';
import 'package:namizo/domain/player/repository.dart';
import 'package:namizo/data/player/repository.dart';
import 'package:namizo/domain/auth/repository.dart';
import 'package:namizo/data/auth/repository.dart';
import 'package:namizo/domain/list/repository.dart';
import 'package:namizo/data/list/repository.dart';
import 'datasources.dart';

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  return HistoryRepositoryImpl(ref.watch(historyLocalDataSourceProvider));
});

final scheduleRepositoryProvider = Provider<ScheduleRepository>((ref) {
  return ScheduleRepositoryImpl(ref.watch(scheduleAniListDataSourceProvider));
});

final animeRepositoryProvider = Provider<AnimeRepository>((ref) {
  return AnimeRepositoryImpl(
    ref.watch(animeLocalDataSourceProvider),
    ref.watch(animeAniListDataSourceProvider),
    ref.watch(animeTvdbDataSourceProvider),
    ref.watch(animeMappingDataSourceProvider),
  );
});

final playerRepositoryProvider = Provider<PlayerRepository>((ref) {
  // Priority-ordered list — first provider to return a non-null source wins.
  // To add Kite or another source:
  //   1. Create data/player/providers/kite/provider.dart implementing StreamingProvider
  //   2. Wire it in di/datasources.dart (kiteStreamingProviderProvider)
  //   3. Add ref.watch(kiteStreamingProviderProvider) to this list
  return PlayerRepositoryImpl([
    ref.watch(animepaheStreamingProviderProvider),
    // ref.watch(kiteStreamingProviderProvider),  // ← add future providers here
  ]);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(tokenStorageProvider));
});

final listSyncRepositoryProvider = Provider<ListSyncRepository>((ref) {
  return ListSyncRepositoryImpl(
    ref.watch(listLocalDataSourceProvider),
    ref.watch(listAniListDataSourceProvider),
  );
});


