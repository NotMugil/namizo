import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables/anime.dart';
import 'tables/entries.dart';
import 'tables/history.dart';
import 'tables/mappings.dart';
import 'tables/new_episodes.dart';
import 'dao/anime.dart';
import 'dao/entries.dart';
import 'dao/history.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    WatchHistories,
    WatchlistItems,
    CachedAnimes,
    TvdbMappings,
    NewEpisodes,
  ],
  daos: [
    HistoryDao,
    EntriesDao,
    AnimeDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbDir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbDir.path, 'namizo.db'));
    return NativeDatabase.createInBackground(file);
  });
}
