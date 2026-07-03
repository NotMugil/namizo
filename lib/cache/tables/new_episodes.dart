import 'package:drift/drift.dart';

@DataClassName('NewEpisodeTableData')
class NewEpisodes extends Table {
  TextColumn get key => text()(); // '${showId}_${seasonNumber}_$episodeNumber'
  IntColumn get showId => integer()();
  TextColumn get showName => text()();
  IntColumn get seasonNumber => integer()();
  IntColumn get episodeNumber => integer()();
  TextColumn get episodeName => text()();
  TextColumn get posterPath => text().nullable()();
  DateTimeColumn get airDate => dateTime()();
  DateTimeColumn get detectedAt => dateTime()();
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {key};
}
