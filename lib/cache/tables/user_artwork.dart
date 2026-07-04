import 'package:drift/drift.dart';

@DataClassName('UserArtworkOverrideData')
class UserArtworkOverrides extends Table {
  IntColumn get anilistId => integer()();
  TextColumn get posterUrl => text().nullable()();
  TextColumn get backdropUrl => text().nullable()();
  TextColumn get bannerUrl => text().nullable()();
  TextColumn get logoUrl => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {anilistId};
}
