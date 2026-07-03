import 'package:dio/dio.dart';
import 'package:namizo/domain/auth/repository.dart';

class AuthInterceptor extends Interceptor {
  final AuthRepository _authRepository;

  AuthInterceptor(this._authRepository);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Inject access token header if session is valid
    final session = await _authRepository.getSession();
    if (session != null) {
      options.headers['Authorization'] = 'Bearer ${session.accessToken}';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // If AniList returns 401 Unauthorized, automatically log out
    if (err.response?.statusCode == 401) {
      await _authRepository.logout();
    }
    handler.next(err);
  }
}
