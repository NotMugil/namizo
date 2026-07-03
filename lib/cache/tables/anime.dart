import 'package:drift/drift.dart';

@DataClassName('CachedAnimeTableData')
class CachedAnimes extends Table {
  IntColumn get anilistId => integer()();
  TextColumn get jsonData => text()();
  DateTimeColumn get cachedAt => dateTime()();
  DateTimeColumn get expiresAt => dateTime()();

  @override
  Set<Column> get primaryKey => {anilistId};
}
