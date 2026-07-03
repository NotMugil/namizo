import 'package:drift/drift.dart';

/// Caches the resolved provider-side show session for a given AniList entry.
/// Keyed by (providerName, anilistId) so each streaming provider (animepahe,
/// kite, etc.) maintains its own session cache independently.
/// Treated as near-permanent — only evicted when a subsequent lookup fails.
@DataClassName('PlayerSessionMappingData')
class PlayerSessionMappings extends Table {
  /// Identifier of the streaming provider, e.g. 'animepahe', 'kite'.
  TextColumn get providerName => text()();

  /// AniList entry ID (season-scoped — each AniList ID is one season).
  IntColumn get anilistId => integer()();

  /// Provider-side show/series session or ID string.
  TextColumn get providerSession => text()();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {providerName, anilistId};
}
