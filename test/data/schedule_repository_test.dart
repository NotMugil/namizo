import 'package:flutter_test/flutter_test.dart';
import 'package:namizo/core/failure.dart';
import 'package:namizo/data/schedule/anilist.dart';
import 'package:namizo/data/schedule/repository.dart';


class FakeScheduleAniListDataSource implements ScheduleAniListDataSource {
  final List<Map<String, dynamic>> _mockRows = [];
  bool _throwError = false;

  void setMockRows(List<Map<String, dynamic>> rows) {
    _mockRows.clear();
    _mockRows.addAll(rows);
  }

  void setThrowError(bool val) {
    _throwError = val;
  }

  @override
  Future<List<Map<String, dynamic>>> getAiringScheduleRange({
    required DateTime start,
    required DateTime end,
  }) async {
    if (_throwError) {
      throw Exception('Simulated network error');
    }
    return _mockRows;
  }
}

void main() {
  group('ScheduleRepositoryImpl', () {
    late FakeScheduleAniListDataSource dataSource;
    late ScheduleRepositoryImpl repository;

    setUp(() {
      dataSource = FakeScheduleAniListDataSource();
      repository = ScheduleRepositoryImpl(dataSource);
    });

    final mockAiringJson = [
      {
        'malid': 100,
        'title': 'Second Show',
        'picture': 'https://example.com/2.jpg',
        'time': 1770000000, // air date later
        'lastep': 12,
        'totalep': 24,
        'score': 8.5,
      },
      {
        'malid': 200,
        'title': 'First Show',
        'picture': 'https://example.com/1.jpg',
        'time': 1760000000, // air date earlier
        'lastep': 3,
        'totalep': 12,
        'score': 9.0,
      }
    ];

    test('getAiringScheduleRange success and sort by air date', () async {
      dataSource.setMockRows(mockAiringJson);

      final result = await repository.getAiringScheduleRange(start: 1000, end: 2000);
      expect(result.isOk, isTrue);

      final list = result.fold((val) => val, (fail) => null);
      expect(list, isNotNull);
      expect(list!.length, equals(2));

      // Should be sorted by airDate ascending
      expect(list.first.showId, equals(200));
      expect(list.first.showName, equals('First Show'));
      expect(list.first.totalEpisodes, equals(12));
      expect(list.first.totalEpisodesText, equals('12'));
      expect(list.first.score, equals(9.0));

      expect(list.last.showId, equals(100));
      expect(list.last.showName, equals('Second Show'));
      expect(list.last.score, equals(8.5));
    });

    test('getAiringScheduleRange handles unknown totalep', () async {
      dataSource.setMockRows([
        {
          'malid': 100,
          'title': 'Show with no total episodes',
          'picture': null,
          'time': 1760000000,
          'lastep': 5,
          'totalep': null,
          'score': null,
        }
      ]);

      final result = await repository.getAiringScheduleRange(start: 1000, end: 2000);
      expect(result.isOk, isTrue);

      final list = result.fold((val) => val, (fail) => null);
      expect(list!.first.totalEpisodesText, equals('?'));
      expect(list.first.score, isNull);
    });

    test('getAiringScheduleRange error returns NetworkFailure', () async {
      dataSource.setThrowError(true);

      final result = await repository.getAiringScheduleRange(start: 1000, end: 2000);
      expect(result.isErr, isTrue);

      final failure = result.fold((val) => null, (fail) => fail);
      expect(failure, isA<NetworkFailure>());
      expect(failure!.message, contains('Failed to fetch airing schedule from AniList'));
    });
  });
}
