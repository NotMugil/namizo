int? _safeInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

double? _safeDouble(dynamic value) {
  if (value == null) return null;
  if (value is double) return value;
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

bool _safeBool(dynamic value) {
  if (value == null) return false;
  if (value is bool) return value;
  if (value is String) {
    final lower = value.trim().toLowerCase();
    return lower == 'true' || lower == '1' || lower == 'yes';
  }
  if (value is num) return value.toInt() != 0;
  return false;
}

class TvdbMappingEntry {
  final int malId;
  final int tvdbId;
  final int tvdbSeason;
  final int start;
  final bool useMapping;

  const TvdbMappingEntry({
    required this.malId,
    required this.tvdbId,
    required this.tvdbSeason,
    required this.start,
    required this.useMapping,
  });

  Map<String, dynamic> toJson() => {
        'malId': malId,
        'tvdbId': tvdbId,
        'tvdbSeason': tvdbSeason,
        'start': start,
        'useMapping': useMapping,
      };

  factory TvdbMappingEntry.fromJson(Map<String, dynamic> json) {
    return TvdbMappingEntry(
      malId: _safeInt(json['malId']) ?? 0,
      tvdbId: _safeInt(json['tvdbId']) ?? 0,
      tvdbSeason: _safeInt(json['tvdbSeason']) ?? 1,
      start: _safeInt(json['start']) ?? 0,
      useMapping: _safeBool(json['useMapping']),
    );
  }
}

class TvdbArtworkMetadata {
  final String? logoUrl;
  final String? posterUrl;
  final String? bannerUrl;
  final String? carouselBackdropUrl;

  const TvdbArtworkMetadata({
    this.logoUrl,
    this.posterUrl,
    this.bannerUrl,
    this.carouselBackdropUrl,
  });

  Map<String, dynamic> toJson() => {
        'logoUrl': logoUrl ?? '',
        'posterUrl': posterUrl ?? '',
        'bannerUrl': bannerUrl ?? '',
        'carouselBackdropUrl': carouselBackdropUrl ?? '',
      };

  factory TvdbArtworkMetadata.fromJson(Map<String, dynamic> json) {
    String? toNullableString(dynamic value) {
      final normalized = value?.toString().trim();
      if (normalized == null || normalized.isEmpty) return null;
      return normalized;
    }

    return TvdbArtworkMetadata(
      logoUrl: toNullableString(json['logoUrl']),
      posterUrl: toNullableString(json['posterUrl']),
      bannerUrl: toNullableString(json['bannerUrl']),
      carouselBackdropUrl: toNullableString(json['carouselBackdropUrl']),
    );
  }
}

class TvdbSimilarSeries {
  final int? tvdbId;
  final int? malId;
  final String? sourceType;
  final String title;
  final String? overview;
  final String? imageUrl;
  final double? score;
  final int? year;

  const TvdbSimilarSeries({
    required this.tvdbId,
    required this.malId,
    required this.sourceType,
    required this.title,
    required this.overview,
    required this.imageUrl,
    required this.score,
    required this.year,
  });

  Map<String, dynamic> toJson() => {
        'tvdbId': tvdbId,
        'malId': malId,
        'sourceType': sourceType ?? 'anime',
        'title': title,
        'overview': overview ?? '',
        'imageUrl': imageUrl ?? '',
        'score': score,
        'year': year,
      };

  factory TvdbSimilarSeries.fromJson(Map<String, dynamic> json) {
    return TvdbSimilarSeries(
      tvdbId: _safeInt(json['tvdbId']),
      malId: _safeInt(json['malId']),
      sourceType: (json['sourceType']?.toString().trim().isEmpty ?? true)
          ? 'anime'
          : json['sourceType']?.toString().trim().toLowerCase(),
      title: json['title']?.toString() ?? '',
      overview: json['overview']?.toString(),
      imageUrl: json['imageUrl']?.toString(),
      score: _safeDouble(json['score']),
      year: _safeInt(json['year']),
    );
  }
}

class TvdbArtworkItem {
  final String url;
  final String thumbnailUrl;
  final String type;       // 'poster', 'banner', 'background', 'clearlogo', etc.
  final String? language;
  final int? width;
  final int? height;
  final double? score;

  const TvdbArtworkItem({
    required this.url,
    required this.thumbnailUrl,
    required this.type,
    this.language,
    this.width,
    this.height,
    this.score,
  });

  Map<String, dynamic> toJson() => {
        'url': url,
        'thumbnailUrl': thumbnailUrl,
        'type': type,
        'language': language,
        'width': width,
        'height': height,
        'score': score,
      };

  factory TvdbArtworkItem.fromJson(Map<String, dynamic> json) {
    return TvdbArtworkItem(
      url: json['url']?.toString() ?? '',
      thumbnailUrl: json['thumbnailUrl']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      language: json['language']?.toString(),
      width: _safeInt(json['width']),
      height: _safeInt(json['height']),
      score: _safeDouble(json['score']),
    );
  }
}
