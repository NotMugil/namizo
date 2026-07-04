import 'source.dart';

abstract class PlayerRepository {
  /// Attempts m3u8 extraction first (DirectSource).
  /// Falls back to embed URL (EmbedSource) if extraction fails.
  /// Returns null only if the anime episode itself cannot be found.
  Future<StreamSource?> resolveSource({
    required String title,
    required int season,
    required int episode,
    required String subDubPreference,
    String preferredQuality = 'auto',
    int? anilistId,
    int? malId,
    void Function(String status)? onStatusUpdate,
  });

  /// Stops the HLS proxy server if running.
  Future<void> dispose();
}
