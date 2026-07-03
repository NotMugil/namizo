import 'dart:convert';
import 'package:namizo/cache/database.dart';
import 'package:namizo/cache/dao/anime.dart';
import 'package:namizo/domain/anime/anime.dart';

class AnimeLocalDataSource {
  final AnimeDao _animeDao;

  AnimeLocalDataSource(this._animeDao);

  Future<Anime?> getCachedAnime(int anilistId) async {
    final cached = await _animeDao.getCachedAnime(anilistId);
    if (cached == null) return null;

    if (DateTime.now().isAfter(cached.expiresAt)) {
      return null;
    }

    try {
      final map = jsonDecode(cached.jsonData) as Map<String, dynamic>;
      return Anime.fromJson(map);
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheAnime(Anime anime, Duration ttl) async {
    final now = DateTime.now();
    final expiresAt = now.add(ttl);
    final jsonData = jsonEncode(anime.toJson());

    await _animeDao.cacheAnime(CachedAnimeTableData(
      anilistId: anime.id,
      jsonData: jsonData,
      cachedAt: now,
      expiresAt: expiresAt,
    ));
  }

  Future<void> clearExpired() async {
    await _animeDao.clearExpiredAnime(DateTime.now());
  }

  Future<void> clearAll() async {
    await _animeDao.clearAllAnime();
  }
}
