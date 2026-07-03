# Phase 5 — Dual Player Design (Embed + Native Decrypted)

## Background

The current player is **100% WebView-based** — the `WebViewPlayer` loads a raw Kwik embed URL (`kwik.cx/e/...`) in an `InAppWebView`. There is no native video player, no m3u8 extraction, and no custom playback controls. The app has a dormant `extractKwikVideoUrl` method in `CloudflareBypassService` that does p,a,c,k,e,d unpacking but **is never called**.

This phase introduces a **sealed `StreamSource`** type with two variants (`DirectSource` / `EmbedSource`), a kwik m3u8 extraction pipeline (ported from Nivio's proven implementation), an HLS proxy server for header injection, and a native `media_kit`-based player with full custom controls. When extraction succeeds → rich native player; when it fails → graceful fallback to the existing WebView embed.

## User Review Required

> [!IMPORTANT]
> **New dependencies**: This phase adds `media_kit` (~12 MB native libs), `cronet_http` (~3 MB), `screen_brightness`, `flutter_volume_controller`, and `wakelock_plus`. This increases APK size by ~15-20 MB but is required for native HLS playback with gesture controls.

> [!WARNING]
> **media_kit initialization**: `MediaKit.ensureInitialized()` must be called in `main.dart` before `runApp()`. This is a one-line change but affects app startup.

## Open Questions

> [!IMPORTANT]
> **Position restore**: The app currently stores `lastPositionSeconds` in watch history but **never reads it** to resume playback. Should I implement seek-to-last-position on player init as part of this phase, or defer it?

> [!IMPORTANT]
> **Playback speed**: A `playbackSpeedProvider` exists in settings but is never applied. Should I wire it into the native player controls as part of this phase?

---

## Proposed Changes

### Dependencies

#### [MODIFY] [pubspec.yaml](file:///home/rei/Github/Anime-Streaming-App/namizo/pubspec.yaml)

Add under `# Video Player`:
```yaml
# Native Video Player (media_kit — libmpv-based)
media_kit: ^1.2.6
media_kit_video: ^2.0.1
media_kit_libs_video: ^1.0.7

# HLS Proxy (Cronet for HTTP/2 upstream)
cronet_http: ^1.9.0
http: any

# Player Gesture Controls
screen_brightness: ^2.1.9
flutter_volume_controller: ^2.0.1
wakelock_plus: ^1.2.8
```

#### [MODIFY] [main.dart](file:///home/rei/Github/Anime-Streaming-App/namizo/lib/main.dart)

Add `MediaKit.ensureInitialized();` before `runApp()`.

---

### Domain Layer — Player Source Model

#### [NEW] `lib/domain/player/source.dart`

The sealed type the user specified. Two variants, one shape each:

```dart
sealed class StreamSource {
  const StreamSource();
}

class DirectSource extends StreamSource {
  final String m3u8Url;           // proxied localhost URL
  final Map<String, String> headers;
  final List<AudioTrack> audioTracks;
  final List<SubtitleTrack> subtitleTracks;
  final List<String> availableQualities;

  const DirectSource({
    required this.m3u8Url,
    this.headers = const {},
    this.audioTracks = const [],
    this.subtitleTracks = const [],
    this.availableQualities = const [],
  });
}

class EmbedSource extends StreamSource {
  final String embedUrl;          // raw kwik.cx/e/... iframe URL
  final Map<String, String> headers;

  const EmbedSource({
    required this.embedUrl,
    this.headers = const {},
  });
}

class AudioTrack {
  final String language;
  final String label;
  const AudioTrack({required this.language, required this.label});
}
```

#### [NEW] `lib/domain/player/repository.dart`

```dart
abstract class PlayerRepository {
  /// Attempts m3u8 extraction first (DirectSource).
  /// Falls back to embed URL (EmbedSource) if extraction fails.
  /// Returns null only if the anime episode itself cannot be found.
  Future<StreamSource?> resolveSource({
    required String title,
    required int season,
    required int episode,
    required String subDubPreference,
    void Function(String status)? onStatusUpdate,
  });

  /// Stops the HLS proxy server (call on player dispose).
  Future<void> dispose();
}
```

---

### Data Layer — Extraction Pipeline

#### [NEW] `lib/data/player/kwik_extractor.dart`

Port of [Nivio's KwikExtractorService](file:///home/rei/Github/Anime-Streaming-App/Nivio/lib/services/scrapers/animepahe/kwik_extractor_service.dart). Key behavior:

1. Spins up a `HeadlessInAppWebView` loading the kwik.cx embed URL
2. Polls up to 15s for:
   - `<source>` tag with `.m3u8` src
   - `eval(function(p,a,c,k,e,d)...)` packed scripts → monkey-patches `window.eval` to intercept unpacked string → regex extracts m3u8/mp4 URL
   - Last resort: regex scans entire HTML for HLS URLs
3. Extracts cookies via `CookieManager`
4. **Critically**: pauses/removes all `<video>` elements before completing (releases hardware decoder lock)
5. 25-second overall timeout, returns `null` on failure
6. Disposes the headless WebView in `finally` block

Returns `KwikExtractionResult(m3u8Url, userAgent, cookies)` on success, `null` on failure.

#### [NEW] `lib/data/player/hls_proxy.dart`

Port of [Nivio's HlsProxyService](file:///home/rei/Github/Anime-Streaming-App/Nivio/lib/services/hls_proxy_service.dart). Singleton local HTTP proxy:

1. Binds `HttpServer` to `127.0.0.1:0` (random port)
2. Uses `CronetClient` (Android Cronet HTTP/2 engine) for upstream requests with correct headers (`Referer: https://kwik.cx/`, `Origin: https://kwik.cx`, `User-Agent`, CORS headers)
3. **M3U8 rewriting**: Intercepts `.m3u8` responses, rewrites all segment URLs and `#EXT-X-KEY` URIs to point through the proxy (base64-encoded query params)
4. Binary `.ts` segments are piped through directly
5. Does NOT forward kwik.cx cookies to CDN domain (Cloudflare would flag it)
6. Exposes `getProxyUrl(targetUrl, userAgent, cookies, referer)` for URL generation
7. `start()` / `stop()` lifecycle

#### [NEW] `lib/data/player/repository.dart`

`PlayerRepositoryImpl` — the orchestrator:

```
resolveSource(title, season, episode, subDub):
  1. Call AnimepaheScraperService.fetchStreamUrl() → StreamResult (kwik embed URL)
  2. If StreamResult is null → return null (episode not found)
  3. If URL contains 'kwik.cx':
     a. onStatusUpdate('Extracting stream...')
     b. Call KwikExtractorService.extract(kwikUrl) → KwikExtractionResult?
     c. If extraction succeeds:
        - Start HlsProxyService
        - Build proxied URL
        - Return DirectSource(m3u8Url: proxiedUrl)
     d. If extraction fails:
        - Return EmbedSource(embedUrl: kwikUrl, headers: streamResult.headers)
  4. Else (non-kwik URL):
     - Return EmbedSource(embedUrl: url, headers: streamResult.headers)
```

This is exactly the "attempt extraction first, degrade gracefully" pattern the user described.

---

### DI Wiring

#### [MODIFY] [datasources.dart](file:///home/rei/Github/Anime-Streaming-App/namizo/lib/di/datasources.dart)

Add `kwikExtractorProvider` (stateless, just provides the class).

#### [MODIFY] [repositories.dart](file:///home/rei/Github/Anime-Streaming-App/namizo/lib/di/repositories.dart)

Add `playerRepositoryProvider` wiring `PlayerRepositoryImpl(scraperService, kwikExtractor, hlsProxy)`.

---

### Presentation Layer — Native Player

#### [NEW] `lib/screens/player/native_player.dart`

Native `media_kit`-based player widget, adapted from [Nivio's KwikNativePlayer](file:///home/rei/Github/Anime-Streaming-App/Nivio/lib/widgets/kwik_native_player.dart). Features:

| Feature | Implementation |
|---------|---------------|
| Core playback | `Player()` + `VideoController` from media_kit |
| Play/pause | Center tap toggle |
| Seekbar | Draggable slider with buffer indicator, position/duration labels |
| Double-tap seek | ±10s with accumulation (+10, +20, +30...) |
| Brightness gesture | Vertical swipe on left half → `ScreenBrightness` |
| Volume gesture | Vertical swipe on right half → `FlutterVolumeController` |
| Screen lock | Long press → hides all controls except unlock button |
| Pinch-to-zoom | Toggle `BoxFit.contain` ↔ `BoxFit.cover` |
| Auto-hide controls | 3-second timer, cancelled on interaction |
| Position restore | Accepts `startAt: Duration?`, seeks after pipeline init |
| Top bar | Back, title, episode info, episodes list, settings |
| Progress callback | `onProgress(position, duration)` for history tracking |
| Completion callback | `onEnded()` for auto-next-episode |

Constructor:
```dart
NativePlayer({
  required String url,
  required Map<String, String> headers,
  Duration? startAt,
  String? title,
  String? subtitle,
  Function(Duration position, Duration duration)? onProgress,
  VoidCallback? onEnded,
  VoidCallback? onBack,
  VoidCallback? onEpisodes,
})
```

#### [NEW] `lib/screens/player/controls/`

Control overlay widgets extracted for reuse:
- `player_seekbar.dart` — Seekbar with buffer indicator
- `player_gesture_layer.dart` — Double-tap seek zones, vertical swipe brightness/volume
- `player_top_bar.dart` — Title, back button, episode/settings buttons
- `player_center_controls.dart` — Play/pause, loading spinner

#### [MODIFY] [player_screen.dart](file:///home/rei/Github/Anime-Streaming-App/namizo/lib/screens/player/player_screen.dart)

Major refactor to branch on `StreamSource` variant:

```dart
// In _initializePlayer():
final playerRepo = ref.read(playerRepositoryProvider);
final source = await playerRepo.resolveSource(
  title: media.title ?? media.name ?? '',
  season: widget.season,
  episode: _currentEpisode,
  subDubPreference: subDubPref,
  onStatusUpdate: (status) => setState(() => _currentProvider = status),
);

// In build():
if (_source is DirectSource) {
  return NativePlayer(
    url: (_source as DirectSource).m3u8Url,
    headers: (_source as DirectSource).headers,
    startAt: _savedPosition,       // NEW: position restore
    title: mediaName,
    subtitle: 'S${widget.season} E$_currentEpisode',
    onProgress: _saveProgress,
    onEnded: _onPlaybackComplete,
    onBack: () => context.pop(),
    onEpisodes: _showEpisodesList,
  );
} else if (_source is EmbedSource) {
  return WebViewPlayer(
    streamUrl: (_source as EmbedSource).embedUrl,
    headers: (_source as EmbedSource).headers,
    isDirect: false,
    onPlayerEvent: _handlePlayerEvent,
  );
}
```

The existing `WebViewPlayer` is untouched — it continues to serve as the embed fallback.

#### [MODIFY] [streaming.dart](file:///home/rei/Github/Anime-Streaming-App/namizo/lib/services/streaming.dart)

Update `isDirectStream()` to return `true` when source is `DirectSource`. Or, since `PlayerScreen` now branches on the sealed type directly, this method may become unnecessary. Either way, the `StreamingService` class itself remains for backward compatibility of the scraper pipeline.

---

## Verification Plan

### Automated Tests

```bash
flutter analyze
flutter test
```

- Unit tests in `test/data/player_repository_test.dart`:
  - Mock `AnimepaheScraperService` → returns StreamResult with kwik URL
  - Mock `KwikExtractorService` → returns extraction result / null
  - Verify: success → `DirectSource`, extraction failure → `EmbedSource`, episode not found → `null`

### Manual Verification

- Build and run on device
- Play an episode → verify native player appears with m3u8 stream
- Simulate extraction failure (e.g., modified kwik URL) → verify WebView fallback loads
- Verify gesture controls: brightness swipe, volume swipe, double-tap seek
- Verify progress saving and AniList sync still work
- Verify next-episode auto-play works from both player modes
