class Episode {
  final int episodeNumber;
  final String? episodeName;
  final String? overview;
  final String? stillPath;
  final double? voteAverage;
  final int? runtime;
  final String? airDate;

  const Episode({
    required this.episodeNumber,
    this.episodeName,
    this.overview,
    this.stillPath,
    this.voteAverage,
    this.runtime,
    this.airDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'episodeNumber': episodeNumber,
      'episodeName': episodeName,
      'overview': overview,
      'stillPath': stillPath,
      'voteAverage': voteAverage,
      'runtime': runtime,
      'airDate': airDate,
    };
  }

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      episodeNumber: json['episodeNumber'] as int,
      episodeName: json['episodeName'] as String?,
      overview: json['overview'] as String?,
      stillPath: json['stillPath'] as String?,
      voteAverage: (json['voteAverage'] as num?)?.toDouble(),
      runtime: json['runtime'] as int?,
      airDate: json['airDate'] as String?,
    );
  }
}
