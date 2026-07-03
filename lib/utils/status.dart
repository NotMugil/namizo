/// Normalizes an AniList watch status string to one of:
/// WATCHING, PLANNING, PAUSED, DROPPED, COMPLETED.
String normalizeWatchStatus(String? rawStatus) {
  switch ((rawStatus ?? '').toUpperCase()) {
    case 'PLANNING':
      return 'PLANNING';
    case 'PAUSED':
      return 'PAUSED';
    case 'DROPPED':
      return 'DROPPED';
    case 'COMPLETED':
      return 'COMPLETED';
    case 'CURRENT':
    case 'REPEATING':
    default:
      return 'WATCHING';
  }
}

/// Returns a human-readable label for watch statuses.
String statusLabel(String status) {
  switch (status.toUpperCase()) {
    case 'CURRENT':
    case 'WATCHING':
      return 'Watching';
    case 'PLANNING':
      return 'Planning';
    case 'COMPLETED':
      return 'Completed';
    case 'DROPPED':
      return 'Dropped';
    case 'PAUSED':
      return 'Paused';
    case 'REPEATING':
      return 'Rewatching';
    default:
      return status;
  }
}

/// Extracts watch status key from raw AniList activity string.
String statusFromActivity(String raw) {
  final s = raw.toLowerCase();
  if (s.contains('dropped')) return 'DROPPED';
  if (s.contains('complete')) return 'COMPLETED';
  if (s.contains('paused')) return 'PAUSED';
  if (s.contains('repeat')) return 'REPEATING';
  if (s.contains('plan')) return 'PLANNING';
  return 'CURRENT';
}

/// Formats the activity status and progress text.
String activityActionText(String status, String progress) {
  switch (status) {
    case 'PLANNING':
      return 'Plans to watch';
    case 'COMPLETED':
      return 'Completed';
    case 'DROPPED':
      return 'Dropped';
    case 'PAUSED':
      return 'Paused';
    case 'REPEATING':
      return 'Rewatching';
    case 'CURRENT':
    default:
      return progress.isNotEmpty ? 'Watching $progress' : 'Watching';
  }
}
