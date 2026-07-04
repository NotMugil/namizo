import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:namizo/domain/player/repository.dart';
import 'package:namizo/domain/player/provider.dart';
import 'package:namizo/domain/player/source.dart';
import 'hls_proxy.dart';

void _log(String msg) {
  if (kDebugMode) debugPrint('🎬 PlayerRepo: $msg');
}

/// Orchestrates a priority-ordered list of [StreamingProvider]s.
///
/// Providers are tried in order. The first non-null result wins.
/// If all providers fail the method returns null.
///
/// ## Adding a new provider (e.g. Kite)
/// 1. Create `data/player/providers/kite/provider.dart` implementing
///    [StreamingProvider].
/// 2. Inject it via `di/datasources.dart`.
/// 3. Add it to the [providers] list in `di/repositories.dart` — order
///    determines priority (index 0 = tried first).
/// 4. No changes needed here or in any domain/application file.
class PlayerRepositoryImpl implements PlayerRepository {
  final List<StreamingProvider> providers;
  final HlsProxyService _hlsProxy = HlsProxyService.instance;

  /// [providers] is a priority-ordered list — first provider that returns a
  /// non-null [StreamSource] wins. Pass at least one provider.
  PlayerRepositoryImpl(this.providers) : assert(providers.isNotEmpty);

  @override
  Future<StreamSource?> resolveSource({
    required String title,
    required int season,
    required int episode,
    required String subDubPreference,
    String preferredQuality = 'auto',
    int? anilistId,
    int? malId,
    void Function(String status)? onStatusUpdate,
  }) async {
    if (anilistId == null) {
      _log('resolveSource: anilistId is null — cannot resolve');
      return null;
    }

    for (final provider in providers) {
      _log('Trying provider: ${provider.displayName}');
      onStatusUpdate?.call('Trying ${provider.displayName}...');

      final source = await provider.resolveSource(
        anilistId: anilistId,
        episodeNumber: episode,
        malId: malId,
        title: title,
        season: season,
        subDub: subDubPreference,
        preferredQuality: preferredQuality,
        onStatusUpdate: onStatusUpdate,
      );

      if (source != null) {
        _log('${provider.displayName} resolved successfully');
        return source;
      }

      _log('${provider.displayName} returned null — trying next provider');
    }

    _log('All providers exhausted — episode not available');
    return null;
  }

  @override
  Future<void> dispose() async {
    await _hlsProxy.stop();
  }
}
