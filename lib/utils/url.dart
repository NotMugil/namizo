import 'package:namizo/core/constants.dart';

/// Returns a fully-qualified poster URL for a given [posterPath].
/// Handles relative Kuroiru paths, absolute URLs, and empty/null values.
String posterUrl(String? posterPath, {String size = posterSize}) {
  if (posterPath == null || posterPath.isEmpty) return '';
  if (posterPath.startsWith('http://') || posterPath.startsWith('https://')) {
    return posterPath;
  }
  if (posterPath.startsWith('/')) {
    return 'https://kuroiru.co$posterPath';
  }
  return posterPath;
}

/// Returns a fully-qualified backdrop URL for a given [backdropPath].
/// Handles relative Kuroiru paths, absolute URLs, and empty/null values.
String backdropUrl(String? backdropPath, {String size = backdropSize}) {
  if (backdropPath == null || backdropPath.isEmpty) return '';
  if (backdropPath.startsWith('http://') ||
      backdropPath.startsWith('https://')) {
    return backdropPath;
  }
  if (backdropPath.startsWith('/')) {
    return 'https://kuroiru.co$backdropPath';
  }
  return backdropPath;
}

/// Resolves a Kuroiru image URL, handling null or empty, relative, and absolute paths.
String? resolveImageUrl(String? imagePath) {
  if (imagePath == null || imagePath.isEmpty) return null;
  if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
    return imagePath;
  }
  if (imagePath.startsWith('/')) {
    return 'https://kuroiru.co$imagePath';
  }
  return imagePath;
}

/// Normalizes a YouTube URL from a raw video ID or link.
String? normalizeYoutubeUrl(String? raw) {
  if (raw == null || raw.trim().isEmpty) return null;
  final value = raw.trim();
  final youtubeIdPattern = RegExp(r'^[a-zA-Z0-9_-]{11}$');
  if (youtubeIdPattern.hasMatch(value)) {
    return 'https://www.youtube.com/watch?v=$value';
  }

  final match = RegExp(
    r'(https?:\/\/(?:www\.)?(?:youtube\.com\/watch\?v=|youtu\.be\/)[a-zA-Z0-9_-]{11})',
    caseSensitive: false,
  ).firstMatch(value);
  return match?.group(1);
}

/// Extracts a YouTube trailer key/URL from videos JSON data.
String? extractTrailerKey(dynamic videosData) {
  if (videosData == null) return null;
  final results = videosData['results'] as List<dynamic>?;
  if (results == null || results.isEmpty) return null;

  for (final video in results) {
    if (video['site'] == 'YouTube' && video['type'] == 'Trailer') {
      final trailerUrl = normalizeYoutubeUrl(video['key']?.toString());
      if (trailerUrl != null) return trailerUrl;
    }
  }

  for (final video in results) {
    if (video['site'] == 'YouTube') {
      final trailerUrl = normalizeYoutubeUrl(video['key']?.toString());
      if (trailerUrl != null) return trailerUrl;
    }
  }

  return null;
}

/// Extracts a trailer URL from metadata details.
String? extractTrailerUrl(Map<String, dynamic> detailsData) {
  final fromVideos = extractTrailerKey(detailsData['videos']);
  if (fromVideos != null) return fromVideos;

  final directCandidates = <dynamic>[
    detailsData['trailer_url'],
    detailsData['yt'],
    detailsData['trailer'],
    detailsData['youtube'],
  ];
  for (final candidate in directCandidates) {
    final trailerUrl = normalizeYoutubeUrl(candidate?.toString());
    if (trailerUrl != null) return trailerUrl;
  }

  return null;
}
