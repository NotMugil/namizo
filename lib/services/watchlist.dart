import 'package:namizo/models/user/watchlist_item.dart';
import 'package:namizo/cache/database.dart';
import 'package:namizo/cache/dao/entries.dart';

class WatchlistService {
  final EntriesDao _dao;
  List<WatchlistItem> _cachedItems = [];
  bool _loaded = false;

  WatchlistService(this._dao);

  Future<void> init() async {
    if (_loaded) return;
    await _loadItems();
  }

  Future<void> _loadItems() async {
    final list = await _dao.getAllItems();
    _cachedItems = list.map(_toModel).toList();
    _loaded = true;
  }

  bool isInWatchlist(int mediaId) {
    return _cachedItems.any((item) => item.id == mediaId);
  }

  List<WatchlistItem> getAllItems() {
    return List.from(_cachedItems);
  }

  Future<void> addToWatchlist(WatchlistItem item) async {
    _cachedItems.removeWhere((x) => x.id == item.id);
    _cachedItems.insert(0, item);
    _cachedItems.sort((a, b) => b.addedAt.compareTo(a.addedAt));
    await _dao.addToWatchlist(_toTableData(item));
  }

  Future<void> removeFromWatchlist(int mediaId) async {
    _cachedItems.removeWhere((item) => item.id == mediaId);
    await _dao.removeFromWatchlist(mediaId);
  }

  Future<void> clearAll() async {
    _cachedItems.clear();
    await _dao.clearAllWatchlist();
  }

  int get count => _cachedItems.length;

  WatchlistItem _toModel(WatchlistItemTableData data) {
    return WatchlistItem(
      id: data.id,
      title: data.title,
      posterPath: data.posterPath,
      backdropPath: data.backdropPath,
      mediaType: data.mediaType,
      addedAt: data.addedAt,
      voteAverage: data.voteAverage,
      releaseDate: data.releaseDate,
      overview: data.overview,
    );
  }

  WatchlistItemTableData _toTableData(WatchlistItem model) {
    return WatchlistItemTableData(
      id: model.id,
      title: model.title,
      posterPath: model.posterPath,
      backdropPath: model.backdropPath,
      mediaType: model.mediaType,
      addedAt: model.addedAt,
      voteAverage: model.voteAverage,
      releaseDate: model.releaseDate,
      overview: model.overview,
      pendingSync: false,
    );
  }
}
