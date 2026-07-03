import 'package:drift/drift.dart';

@DataClassName('WatchlistItemTableData')
class WatchlistItems extends Table {
  IntColumn get id => integer()(); // mediaId
  TextColumn get title => text()();
  TextColumn get posterPath => text().nullable()();
  TextColumn get backdropPath => text().nullable()();
  TextColumn get mediaType => text()();
  DateTimeColumn get addedAt => dateTime()();
  RealColumn get voteAverage => real().nullable()();
  TextColumn get releaseDate => text().nullable()();
  TextColumn get overview => text().nullable()();
  BoolColumn get pendingSync => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class WatchlistSyncQueue extends Table {
  IntColumn get mediaId => integer()();
  TextColumn get status => text()();
  IntColumn get progress => integer()();
  RealColumn get score => real().nullable()();
  BoolColumn get pendingSync => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {mediaId};
}
