import 'package:namizo/core/result.dart';
import 'package:namizo/core/failure.dart';
import 'package:namizo/domain/schedule/schedule.dart';
import 'package:namizo/domain/schedule/repository.dart';
import 'anilist.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  final ScheduleAniListDataSource _aniList;

  ScheduleRepositoryImpl(this._aniList);

  @override
  Future<Result<List<AiringSchedule>, AppFailure>> getAiringScheduleRange({
    required int start,
    required int end,
  }) async {
    try {
      final startDate = DateTime.fromMillisecondsSinceEpoch(start * 1000);
      final endDate = DateTime.fromMillisecondsSinceEpoch(end * 1000);

      final rawList = await _aniList.getAiringScheduleRange(
        start: startDate,
        end: endDate,
      );

      final parsed = rawList
          .map((json) {
            final showId = json['malid'] as int;
            final showName = json['title'] as String;
            final posterPath = json['picture'] as String?;
            final airDate = DateTime.fromMillisecondsSinceEpoch((json['time'] as int) * 1000);
            final lastEpisode = json['lastep'] as int;
            final totalEpisodes = json['totalep'] as int?;
            final score = json['score'] as double?;

            return AiringSchedule(
              showId: showId,
              showName: showName,
              posterPath: posterPath,
              airDate: airDate,
              lastEpisode: lastEpisode,
              totalEpisodes: totalEpisodes,
              score: score,
            );
          })
          .toList()
        ..sort((a, b) => a.airDate.compareTo(b.airDate));

      return Ok(parsed);
    } catch (e) {
      return Err(NetworkFailure(
        message: 'Failed to fetch airing schedule from AniList',
        originalException: e,
      ));
    }
  }
}
