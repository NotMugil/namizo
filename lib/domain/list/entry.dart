enum ListStatus { planning, watching, completed, dropped, paused }

class ListEntry {
  final int mediaId;
  final ListStatus status;
  final int progress;
  final double? score;
  final bool pendingSync;

  const ListEntry({
    required this.mediaId,
    required this.status,
    required this.progress,
    this.score,
    this.pendingSync = false,
  });

  ListEntry copyWith({
    int? mediaId,
    ListStatus? status,
    int? progress,
    double? score,
    bool? pendingSync,
  }) {
    return ListEntry(
      mediaId: mediaId ?? this.mediaId,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      score: score ?? this.score,
      pendingSync: pendingSync ?? this.pendingSync,
    );
  }
}
