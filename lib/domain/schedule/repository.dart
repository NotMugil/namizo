import 'package:namizo/core/result.dart';
import 'package:namizo/core/failure.dart';
import 'schedule.dart';

abstract class ScheduleRepository {
  Future<Result<List<AiringSchedule>, AppFailure>> getAiringScheduleRange({
    required int start,
    required int end,
  });
}
