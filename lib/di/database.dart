import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/cache/database.dart';
import 'package:namizo/cache/dao/anime.dart';
import 'package:namizo/cache/dao/entries.dart';
import 'package:namizo/cache/dao/history.dart';
import 'package:namizo/cache/dao/player.dart';

/// Database provider for AppDatabase.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

/// DAO providers.
final historyDaoProvider = Provider<HistoryDao>((ref) {
  return ref.watch(appDatabaseProvider).historyDao;
});

final entriesDaoProvider = Provider<EntriesDao>((ref) {
  return ref.watch(appDatabaseProvider).entriesDao;
});

final animeDaoProvider = Provider<AnimeDao>((ref) {
  return ref.watch(appDatabaseProvider).animeDao;
});

final playerDaoProvider = Provider<PlayerDao>((ref) {
  return ref.watch(appDatabaseProvider).playerDao;
});
