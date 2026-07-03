import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Cleans and formats raw description text by removing/replacing HTML tags and entities.
String formatDescription(
  String? text, {
  String defaultValue = 'No description available for this title yet.',
}) {
  if (text == null || text.isEmpty) return defaultValue;

  var cleaned = text;

  // 1. Replace <br>, <br/>, <br /> with newline
  cleaned = cleaned.replaceAll(
    RegExp(r'<br\s*/?>', caseSensitive: false),
    '\n',
  );

  // 2. Replace paragraph tags <p>...</p> with newlines
  cleaned = cleaned.replaceAll(
    RegExp(r'</p>\s*<p>', caseSensitive: false),
    '\n\n',
  );
  cleaned = cleaned.replaceAll(RegExp(r'<\/?p>', caseSensitive: false), '');

  // 3. Remove formatting tags like <i>, </i>, <b>, </b>, <u>, </u>, <em>, </em>, <strong>, </strong>, etc.
  cleaned = cleaned.replaceAll(
    RegExp(
      r'<\/?[i|b|u|em|strong|span|a|div][^>]*>',
      caseSensitive: false,
    ),
    '',
  );

  // 4. Decode common HTML entities
  final entities = {
    r'&amp;': '&',
    r'&lt;': '<',
    r'&gt;': '>',
    r'&quot;': '"',
    r'&#39;': "'",
    r'&apos;': "'",
    r'&nbsp;': ' ',
    r'&ndash;': '–',
    r'&mdash;': '—',
  };

  entities.forEach((entity, replacement) {
    cleaned = cleaned.replaceAll(
      RegExp(entity, caseSensitive: false),
      replacement,
    );
  });

  // 5. Clean up multiple consecutive newlines or leading/trailing whitespace
  cleaned = cleaned.replaceAll(RegExp(r'\n{3,}'), '\n\n');

  return cleaned.trim();
}

/// Checks if a string contains Japanese characters.
bool hasJapaneseText(String title) {
  return RegExp(r'[\u3040-\u30FF\u3400-\u9FFF]').hasMatch(title);
}

/// Returns the label for the sort selection.
String sortLabel(String sortBy) {
  switch (sortBy) {
    case 'relevance':
      return 'Relevance';
    case 'popularity':
      return 'Popular';
    case 'rating':
      return 'Rating';
    case 'year':
      return 'Newest';
    case 'title':
      return 'A-Z';
    default:
      return 'Sort';
  }
}

/// Returns the label for the media type filter.
String typeFilterLabel(String value) {
  switch (value) {
    case 'tv':
      return 'TV';
    case 'movie':
      return 'Movie';
    case 'ova':
      return 'OVA';
    case 'ona':
      return 'ONA';
    default:
      return 'Type';
  }
}

/// Returns the label for the score filter.
String scoreFilterLabel(double? value) {
  if (value == null) return 'Score';
  return 'Score ${value.toStringAsFixed(1)}+';
}

/// Returns the label for the release year filter.
String yearFilterLabel(int? value) {
  if (value == null) return 'Year';
  return '$value+';
}

/// Returns the label for feed categories in settings.
String homeFeedLabel(String key) {
  switch (key) {
    case 'yourList':
      return 'Your List';
    case 'planning':
      return 'Planning to Watch';
    case 'continueWatching':
      return 'Continue Watching';
    case 'popular':
      return 'All Time Popular';
    case 'trending':
      return 'Trending Now';
    case 'topRated':
      return 'Top Rated Anime';
    case 'romance':
      return 'Romance';
    case 'action':
      return 'Action';
    case 'adventure':
      return 'Adventure';
    case 'fantasy':
      return 'Fantasy';
    default:
      return key;
  }
}

/// Helper to format dynamic values in statistics, returning '-' if null.
String formatDisplay(dynamic value) => value?.toString() ?? '-';

/// Returns a human-readable label for related media types.
String relatedTypeLabel(String? sourceType) {
  switch ((sourceType ?? '').toLowerCase()) {
    case 'movie':
      return 'Movie';
    case 'ova':
      return 'OVA';
    case 'ona':
      return 'ONA';
    case 'special':
      return 'Special';
    default:
      return 'Show';
  }
}

/// Returns a PhosphorIconData for related media types.
PhosphorIconData relatedTypeIcon(String? sourceType) {
  switch ((sourceType ?? '').toLowerCase()) {
    case 'movie':
      return PhosphorIconsRegular.filmSlate;
    case 'ova':
    case 'ona':
    case 'special':
      return PhosphorIconsRegular.videoCamera;
    default:
      return PhosphorIconsRegular.television;
  }
}

/// Normalizes media type string for router navigation parameters.
String normalizeMediaType(String? mediaType) {
  if (mediaType == null) return 'tv';
  return mediaType.toLowerCase() == 'movie' ? 'movie' : 'tv';
}
