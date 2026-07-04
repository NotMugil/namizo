import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

class SkipTime {
  final Duration startTime;
  final Duration endTime;
  final String type; // 'op' (intro), 'ed' (outro), 'recap', etc.

  const SkipTime({
    required this.startTime,
    required this.endTime,
    required this.type,
  });

  @override
  String toString() {
    return 'SkipTime(type: $type, startTime: $startTime, endTime: $endTime)';
  }
}

void _log(String msg) {
  if (kDebugMode) debugPrint('⏭️ AniSkipService: $msg');
}

class AniSkipService {
  static Future<List<SkipTime>> getSkipTimes(int malId, int episodeNumber) async {
    try {
      final url = Uri.parse(
        'https://api.aniskip.com/v2/skip-times/$malId/$episodeNumber'
        '?types=op&types=ed&types=recap&types=mixed-op&types=mixed-ed&episodeLength=0'
      );

      _log('Fetching skip times: $url');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['found'] == true) {
          final List<dynamic> results = data['results'] ?? [];
          final List<SkipTime> skipTimes = [];

          for (final r in results) {
            final interval = r['interval'];
            if (interval != null) {
              final double start = (interval['startTime'] as num).toDouble();
              final double end = (interval['endTime'] as num).toDouble();
              skipTimes.add(
                SkipTime(
                  startTime: Duration(milliseconds: (start * 1000).toInt()),
                  endTime: Duration(milliseconds: (end * 1000).toInt()),
                  type: r['skipType'] ?? 'unknown',
                ),
              );
            }
          }
          _log('Found ${skipTimes.length} skip times');
          return skipTimes;
        }
      }
    } catch (e, st) {
      _log('Error fetching skip times: $e\n$st');
    }
    return [];
  }
}
