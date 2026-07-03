import 'package:drift/drift.dart';
import '../database.dart';
import '../tables/anime.dart';
import '../tables/mappings.dart';

part 'anime.g.dart';

@DriftAccessor(tables: [CachedAnimes, TvdbMappings])
class AnimeDao extends DatabaseAccessor<AppDatabase> with _$AnimeDaoMixin {
  AnimeDao(AppDatabase db) : super(db);

  // Anime Cache
  Future<CachedAnimeTableData?> getCachedAnime(int anilistId) {
    return (select(cachedAnimes)..where((t) => t.anilistId.equals(anilistId))).getSingleOrNull();
  }

  Future<void> cacheAnime(CachedAnimeTableData data) {
    return into(cachedAnimes).insertOnConflictUpdate(data);
  }

  Future<void> clearExpiredAnime(DateTime now) {
    return (delete(cachedAnimes)..where((t) => t.expiresAt.isSmallerThanValue(now))).go();
  }



  Future<void> clearAllAnime() {
    return delete(cachedAnimes).go();
  }

  // Mappings
  Future<TvdbMappingTableData?> getTvdbMapping(int malId) {
    return (select(tvdbMappings)..where((t) => t.malId.equals(malId))).getSingleOrNull();
  }

  Future<void> saveTvdbMapping(TvdbMappingTableData data) {
    return into(tvdbMappings).insertOnConflictUpdate(data);
  }

  Future<void> clearAllMappings() {
    return delete(tvdbMappings).go();
  }
}
