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
import 'tables/player_sessions.dart';
import 'tables/user_artwork.dart';
import 'dao/anime.dart';
import 'dao/entries.dart';
import 'dao/history.dart';
import 'dao/player.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    WatchHistories,
    WatchlistItems,
    WatchlistSyncQueue,
    CachedAnimes,
    TvdbMappings,
    NewEpisodes,
    PlayerSessionMappings,
    UserArtworkOverrides,
  ],
  daos: [
    HistoryDao,
    EntriesDao,
    AnimeDao,
    PlayerDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // Phase 6: add offline sync queue table
        await m.createTable(watchlistSyncQueue);
      }
      if (from < 3) {
        // Phase 5 refactor: add provider session cache table
        await m.createTable(playerSessionMappings);
      }
      if (from < 4) {
        // Add user artwork overrides table
        await m.createTable(userArtworkOverrides);
      }
      if (from < 5) {
        // Clear cached animes to refresh outdated artwork cache with new high-quality selections
        await delete(cachedAnimes).go();
      }
      if (from < 6) {
        // Clear cached animes again to reload full list of posters/banners with handles List/Map payload formats
        await delete(cachedAnimes).go();
      }
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbDir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbDir.path, 'namizo.db'));
    return NativeDatabase.createInBackground(file);
  });
}
