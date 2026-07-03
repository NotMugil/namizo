import 'package:flutter_test/flutter_test.dart';
import 'package:namizo/domain/history/progress.dart';
import 'package:namizo/data/history/local.dart';

import 'package:namizo/data/history/repository.dart';
import 'package:namizo/cache/database.dart';

class FakeHistoryLocalDataSource implements HistoryLocalDataSource {
  final Map<int, WatchHistoryTableData> _storage = {};

  @override
  Future<List<WatchHistoryTableData>> getAllHistory() async {
    return _storage.values.toList()
      ..sort((a, b) => b.lastWatchedAt.compareTo(a.lastWatchedAt));
  }

  @override
  Future<WatchHistoryTableData?> getHistory(int tmdbId) async {
    return _storage[tmdbId];
  }

  @override
  Future<void> saveProgress(WatchHistoryTableData data) async {
    _storage[data.tmdbId] = data;
  }

  @override
  Future<void> deleteHistory(int tmdbId) async {
    _storage.remove(tmdbId);
  }

  @override
  Future<void> clearAllHistory() async {
    _storage.clear();
  }
}

void main() {
  group('HistoryRepositoryImpl', () {
    late FakeHistoryLocalDataSource localDataSource;
    late HistoryRepositoryImpl repository;

    setUp(() {
      localDataSource = FakeHistoryLocalDataSource();
      repository = HistoryRepositoryImpl(localDataSource);
    });

    final testProgress = WatchProgress(
      id: '123',
      tmdbId: 123,
      mediaType: 'movie',
      title: 'Test Movie',
      posterPath: '/path.jpg',
      currentSeason: 1,
      currentEpisode: 1,
      totalSeasons: 1,
      totalEpisodes: 1,
      lastPositionSeconds: 50,
      totalDurationSeconds: 100,
      progressPercent: 0.5,
      lastWatchedAt: DateTime(2026, 7, 3),
      createdAt: DateTime(2026, 7, 3),
      isCompleted: false,
      episodes: {},
    );

    test('saveProgress and getProgress success', () async {
      final saveResult = await repository.saveProgress(testProgress);
      expect(saveResult.isOk, isTrue);

      final getResult = await repository.getProgress(123);
      expect(getResult.isOk, isTrue);
      
      final progress = getResult.fold((val) => val, (fail) => null);
      expect(progress, isNotNull);
      expect(progress!.tmdbId, equals(123));
      expect(progress.title, equals('Test Movie'));
      expect(progress.isCompleted, isFalse);
    });

    test('getAllProgress sorting', () async {
      final p1 = testProgress;
      final p2 = testProgress.copyWith(
        id: '456',
        tmdbId: 456,
        lastWatchedAt: DateTime(2026, 7, 4),
      );

      await repository.saveProgress(p1);
      await repository.saveProgress(p2);

      final result = await repository.getAllProgress();
      expect(result.isOk, isTrue);
      
      final list = result.fold((val) => val, (fail) => null);
      expect(list, isNotNull);
      expect(list!.length, equals(2));
      // sorted desc by lastWatchedAt, so p2 (July 4) should be first
      expect(list.first.tmdbId, equals(456));
      expect(list.last.tmdbId, equals(123));
    });

    test('getContinueWatching filters completed items', () async {
      final uncompleted = testProgress;
      final completed = testProgress.copyWith(
        id: '456',
        tmdbId: 456,
        isCompleted: true,
      );

      await repository.saveProgress(uncompleted);
      await repository.saveProgress(completed);

      final result = await repository.getContinueWatching();
      expect(result.isOk, isTrue);
      
      final list = result.fold((val) => val, (fail) => null);
      expect(list, isNotNull);
      expect(list!.length, equals(1));
      expect(list.first.tmdbId, equals(123));
    });

    test('deleteHistory removes item', () async {
      await repository.saveProgress(testProgress);
      
      final deleteResult = await repository.deleteHistory(123);
      expect(deleteResult.isOk, isTrue);

      final getResult = await repository.getProgress(123);
      expect(getResult.fold((val) => val, (fail) => 'error'), isNull);
    });

    test('clearAllHistory removes all items', () async {
      await repository.saveProgress(testProgress);
      await repository.saveProgress(testProgress.copyWith(id: '456', tmdbId: 456));

      final clearResult = await repository.clearAllHistory();
      expect(clearResult.isOk, isTrue);

      final getResult = await repository.getAllProgress();
      expect(getResult.fold((val) => val.length, (fail) => -1), equals(0));
    });
  });
}
