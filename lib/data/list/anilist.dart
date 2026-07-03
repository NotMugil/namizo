import 'package:dio/dio.dart';
import 'package:namizo/domain/list/entry.dart';

class ListAniListDataSource {
  final Dio _dio;

  ListAniListDataSource(this._dio);

  Future<bool> saveMediaListEntry(ListEntry entry) async {
    const mutation = r'''
      mutation ($mediaId: Int, $status: MediaListStatus, $progress: Int, $score: Float) {
        SaveMediaListEntry (mediaId: $mediaId, status: $status, progress: $progress, score: $score) {
          id
          status
          progress
        }
      }
    ''';

    try {
      final response = await _dio.post<dynamic>(
        'https://graphql.anilist.co',
        data: {
          'query': mutation,
          'variables': {
            'mediaId': entry.mediaId,
            'status': entry.status.name.toUpperCase(),
            'progress': entry.progress,
            'score': entry.score,
          }
        },
      );
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
