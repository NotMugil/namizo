import 'package:drift/drift.dart';

@DataClassName('WatchHistoryTableData')
class WatchHistories extends Table {
  TextColumn get id => text()(); // tmdbId as string
  IntColumn get tmdbId => integer()();
  TextColumn get mediaType => text()();
  TextColumn get title => text()();
  TextColumn get posterPath => text().nullable()();
  IntColumn get currentSeason => integer()();
  IntColumn get currentEpisode => integer()();
  IntColumn get totalSeasons => integer()();
  IntColumn get totalEpisodes => integer().nullable()();
  IntColumn get lastPositionSeconds => integer()();
  IntColumn get totalDurationSeconds => integer()();
  RealColumn get progressPercent => real()();
  DateTimeColumn get lastWatchedAt => dateTime()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get isCompleted => boolean()();
  TextColumn get episodesJson => text()(); // Map<String, EpisodeProgress> json string

  @override
  Set<Column> get primaryKey => {id};
}
