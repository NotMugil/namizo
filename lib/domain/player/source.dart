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

class SubtitleTrack {
  final String id;
  final String language;
  final String label;
  const SubtitleTrack({required this.id, required this.language, required this.label});
}
