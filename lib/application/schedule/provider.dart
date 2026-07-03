import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/domain/schedule/schedule.dart';
import 'package:namizo/di/repositories.dart';


final airingScheduleProvider =
    FutureProvider.family<List<AiringSchedule>, ({int start, int end})>((ref, range) async {
  final repository = ref.watch(scheduleRepositoryProvider);
  final result = await repository.getAiringScheduleRange(start: range.start, end: range.end);
  return result.fold(
    (list) => list,
    (failure) => throw failure,
  );
});
