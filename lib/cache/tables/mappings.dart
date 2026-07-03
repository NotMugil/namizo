import 'package:drift/drift.dart';

@DataClassName('TvdbMappingTableData')
class TvdbMappings extends Table {
  IntColumn get malId => integer()();
  IntColumn get tvdbId => integer()();
  IntColumn get tvdbSeason => integer()();
  IntColumn get anilistId => integer().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {malId};
}
