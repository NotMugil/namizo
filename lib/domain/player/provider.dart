import 'source.dart';

/// Abstract interface every streaming provider must implement.
///
/// A [StreamingProvider] is responsible for resolving a single anime episode
/// (identified by its AniList metadata) to a [StreamSource] that the player
/// can consume. The repository holds a priority-ordered list of providers and
/// tries each in turn until one succeeds.
///
/// ## Adding a new provider
/// 1. Create `data/player/providers/<name>/provider.dart` implementing this class.
/// 2. Register it in `di/datasources.dart` and add it to the provider list in
///    `data/player/repository.dart`.
/// 3. No other files need to change.
abstract class StreamingProvider {
  /// Short, stable identifier for this provider (e.g. 'animepahe', 'kite').
  /// Used as the cache key in the session-mapping table — do not change after
  /// production data exists for this provider.
  String get id;

  /// Human-readable display name shown in the player status UI.
  String get displayName;

  /// Attempts to resolve the episode to a playable [StreamSource].
  ///
  /// - [anilistId]  : AniList ID of the **season** entry (episode numbers reset
  ///                  to 1 per season — each AniList ID is one season).
  /// - [episodeNumber]: Season-local episode number (1-indexed).
  /// - [malId]      : MyAnimeList ID; may be null for AniList-only titles.
  /// - [title]      : Romaji title, used as fallback when ID-based lookup fails.
  /// - [season]     : Franchise season number (1-indexed); only used in the
  ///                  title text-search path, not for ID-based resolution.
  /// - [subDub]     : Preferred audio track — 'sub' or 'dub'.
  /// - [onStatusUpdate]: Optional callback to surface progress to the UI.
  ///
  /// Returns null if this provider cannot serve the episode (not found, rate
  /// limited, extraction failed, etc.) so the caller can fall back to the
  /// next provider in the list.
  Future<StreamSource?> resolveSource({
    required int anilistId,
    required int episodeNumber,
    int? malId,
    String title = '',
    int season = 1,
    String subDub = 'sub',
    String preferredQuality = 'auto',
    void Function(String status)? onStatusUpdate,
  });
}
