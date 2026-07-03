import 'package:drift/drift.dart';
import '../database.dart';
import '../tables/player_sessions.dart';

part 'player.g.dart';

@DriftAccessor(tables: [PlayerSessionMappings])
class PlayerDao extends DatabaseAccessor<AppDatabase> with _$PlayerDaoMixin {
  PlayerDao(AppDatabase db) : super(db);

  Future<PlayerSessionMappingData?> getSession(String providerName, int anilistId) {
    return (select(playerSessionMappings)
          ..where((t) =>
              t.providerName.equals(providerName) &
              t.anilistId.equals(anilistId)))
        .getSingleOrNull();
  }

  Future<void> saveSession(PlayerSessionMappingData data) {
    return into(playerSessionMappings).insertOnConflictUpdate(data);
  }

  Future<void> deleteSession(String providerName, int anilistId) {
    return (delete(playerSessionMappings)
          ..where((t) =>
              t.providerName.equals(providerName) &
              t.anilistId.equals(anilistId)))
        .go();
  }
}
