/// Helper to check if an episode is in the future or has no air date yet.
bool isUnaired(String? airDate) {
  if (airDate == null || airDate.isEmpty) return true;
  try {
    final date = DateTime.parse(airDate);
    final today = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    return DateTime(date.year, date.month, date.day).isAfter(today);
  } catch (_) {
    return true;
  }
}

/// Returns a human-readable relative date string (e.g. "Today", "Yesterday", "In 3 days").
String relativeDate(String? dateStr) {
  if (dateStr == null || dateStr.isEmpty) return '';
  try {
    final date = DateTime.parse(dateStr);
    final today = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    final target = DateTime(date.year, date.month, date.day);
    final diff = target.difference(today).inDays;

    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff == -1) return 'Yesterday';

    if (diff > 0) {
      if (diff < 7) return 'In $diff days';
      if (diff < 14) return 'In 1 week';
      if (diff < 21) return 'In 2 weeks';
      if (diff < 28) return 'In 3 weeks';
      if (diff >= 365) {
        final years = (diff / 365.25).round();
        return 'In ${years == 1 ? '1 year' : '$years years'}';
      }
      final months = (diff / 30.5).round();
      return 'In ${months == 1 ? '1 month' : '$months months'}';
    } else {
      final abs = diff.abs();
      if (abs < 7) return '$abs days ago';
      if (abs < 14) return '1 week ago';
      if (abs < 21) return '2 weeks ago';
      if (abs < 28) return '3 weeks ago';
      if (abs >= 365) {
        final years = (abs / 365.25).round();
        return '${years == 1 ? '1 year' : '$years years'} ago';
      }
      final months = (abs / 30.5).round();
      return '${months == 1 ? '1 month' : '$months months'} ago';
    }
  } catch (_) {
    return '';
  }
}

/// Extracts the year string from an ISO date string (e.g. "2026-07-01" -> "2026").
String formatYear(String? dateStr) {
  if (dateStr == null || dateStr.isEmpty) return '';
  return dateStr.split('-').first.trim();
}

/// Formats a DateTime object for schedule headers (e.g., "Wed, Jul 1").
String formatScheduleDate(DateTime date) {
  final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  final months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  return '${days[date.weekday - 1]}, ${months[date.month - 1]} ${date.day}';
}

/// Formats a release date string to a year, returning 'N/A' if null/empty.
String formatYearOrNA(String? dateStr) {
  if (dateStr == null || dateStr.isEmpty) return 'N/A';
  final year = dateStr.split('-').first.trim();
  return year.isEmpty ? 'N/A' : year;
}

