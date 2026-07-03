import 'package:dio/dio.dart';

class ScheduleAniListDataSource {
  final Dio _dio;

  ScheduleAniListDataSource(this._dio);

  static const String _query = r'''
query AiringScheduleRange($page: Int, $from: Int, $to: Int) {
  Page(page: $page, perPage: 50) {
    pageInfo {
      hasNextPage
    }
    airingSchedules(
      airingAt_greater: $from
      airingAt_lesser: $to
      sort: TIME
    ) {
      airingAt
      episode
      media {
        idMal
        episodes
        averageScore
        title {
          userPreferred
          english
          romaji
        }
        coverImage {
          large
        }
      }
    }
  }
}
''';

  Future<List<Map<String, dynamic>>> getAiringScheduleRange({
    required DateTime start,
    required DateTime end,
  }) async {
    final startUtc = DateTime.utc(start.year, start.month, start.day);
    final endUtc = DateTime.utc(end.year, end.month, end.day);
    final from = (startUtc.millisecondsSinceEpoch ~/ 1000) - 1;
    final to = (endUtc.millisecondsSinceEpoch ~/ 1000) + 1;
    if (to <= from) return const [];

    final rows = <Map<String, dynamic>>[];
    var page = 1;
    var hasNextPage = true;

    while (hasNextPage) {
      final response = await _dio.post<dynamic>(
        '',
        data: {
          'query': _query,
          'variables': {'page': page, 'from': from, 'to': to},
        },
      );

      final data = response.data;
      if (data is! Map) break;
      final typed = Map<String, dynamic>.from(data);
      final errors = typed['errors'];
      if (errors is List && errors.isNotEmpty) break;

      final payload = typed['data'];
      if (payload is! Map) break;
      final pageMap = payload['Page'];
      if (pageMap is! Map) break;

      final pageInfo = pageMap['pageInfo'];
      if (pageInfo is Map) {
        hasNextPage = pageInfo['hasNextPage'] == true;
      } else {
        hasNextPage = false;
      }

      final schedules = pageMap['airingSchedules'];
      if (schedules is List) {
        for (final item in schedules.whereType<Map>()) {
          final map = Map<String, dynamic>.from(item);
          final mediaObj = map['media'];
          if (mediaObj is! Map) continue;
          final media = Map<String, dynamic>.from(mediaObj);

          final malId = (media['idMal'] as num?)?.toInt();
          final airingAt = (map['airingAt'] as num?)?.toInt();
          if (malId == null || malId <= 0 || airingAt == null || airingAt <= 0) {
            continue;
          }

          final titleObj = media['title'];
          final titleMap = titleObj is Map
              ? Map<String, dynamic>.from(titleObj)
              : const <String, dynamic>{};
          final title = (titleMap['userPreferred'] ??
                  titleMap['english'] ??
                  titleMap['romaji'] ??
                  'Unknown')
              .toString();

          final coverObj = media['coverImage'];
          final coverMap = coverObj is Map
              ? Map<String, dynamic>.from(coverObj)
              : const <String, dynamic>{};

          final averageScore = (media['averageScore'] as num?)?.toDouble();

          rows.add({
            'malid': malId,
            'title': title,
            'picture': coverMap['large']?.toString(),
            'time': airingAt,
            'lastep': (map['episode'] as num?)?.toInt() ?? 0,
            'totalep': (media['episodes'] as num?)?.toInt(),
            'score': averageScore != null ? averageScore / 10 : null,
          });
        }
      }

      page++;
      if (page > 20) break;
    }

    return rows;
  }
}
