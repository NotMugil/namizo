import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:namizo/core/config.dart';
import 'package:namizo/core/constants.dart';
import 'package:namizo/core/network/interceptors/auth.dart';
import 'repositories.dart';
import 'dart:async';

class RateLimitInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries;

  RateLimitInterceptor({required this.dio, this.maxRetries = 3});

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final response = err.response;
    if (response != null && response.statusCode == 429) {
      final options = err.requestOptions;
      int retryCount = options.extra['retry_count'] ?? 0;

      if (retryCount < maxRetries) {
        retryCount++;
        options.extra['retry_count'] = retryCount;

        // Try parsing retry-after header or default to 3 seconds
        int retryAfterSeconds = 3;
        final retryAfterHeader = response.headers.value('retry-after');
        if (retryAfterHeader != null) {
          retryAfterSeconds = int.tryParse(retryAfterHeader) ?? 3;
        } else {
          final resetHeader = response.headers.value('x-ratelimit-reset');
          if (resetHeader != null) {
            final resetTime = int.tryParse(resetHeader);
            if (resetTime != null) {
              final nowSeconds = DateTime.now().millisecondsSinceEpoch ~/ 1000;
              retryAfterSeconds = (resetTime - nowSeconds).clamp(1, 60);
            }
          }
        }

        // Delay the retry
        await Future.delayed(Duration(seconds: retryAfterSeconds));

        try {
          // Clone requestOptions for retry
          final retryResponse = await dio.request<dynamic>(
            options.path,
            data: options.data,
            queryParameters: options.queryParameters,
            options: Options(
              method: options.method,
              headers: options.headers,
              extra: options.extra,
              responseType: options.responseType,
              contentType: options.contentType,
              validateStatus: options.validateStatus,
            ),
          );
          return handler.resolve(retryResponse);
        } on DioException catch (retryErr) {
          return handler.next(retryErr);
        }
      }
    }
    return handler.next(err);
  }
}

final aniListDioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfigurations.anilistGraphQlBaseUrl,
      connectTimeout: standardTimeout,
      receiveTimeout: standardTimeout,
      headers: const {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );
  dio.interceptors.add(RateLimitInterceptor(dio: dio));
  dio.interceptors.add(AuthInterceptor(ref.watch(authRepositoryProvider)));
  return dio;
});
