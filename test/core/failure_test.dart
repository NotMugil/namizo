import 'package:flutter_test/flutter_test.dart';
import 'package:namizo/core/failure.dart';

void main() {
  group('AppFailure', () {
    test('NetworkFailure construction and properties', () {
      final exception = Exception('Connection timed out');
      final failure = NetworkFailure(
        message: 'Network error occurred',
        statusCode: 504,
        originalException: exception,
      );

      expect(failure.message, equals('Network error occurred'));
      expect(failure.statusCode, equals(504));
      expect(failure.originalException, equals(exception));
      expect(failure.toString(), contains('NetworkFailure'));
      expect(failure.toString(), contains('statusCode: 504'));
    });

    test('NotFoundFailure construction and properties', () {
      const failure = NotFoundFailure('Resource not found');
      expect(failure.message, equals('Resource not found'));
      expect(failure.toString(), contains('NotFoundFailure'));
    });

    test('CacheFailure construction and properties', () {
      final exception = Exception('Database corrupt');
      final failure = CacheFailure(
        message: 'Cache read error',
        originalException: exception,
      );

      expect(failure.message, equals('Cache read error'));
      expect(failure.originalException, equals(exception));
      expect(failure.toString(), contains('CacheFailure'));
    });

    test('AuthFailure construction and properties', () {
      final exception = Exception('Token expired');
      final failure = AuthFailure(
        message: 'Unauthorized',
        originalException: exception,
      );

      expect(failure.message, equals('Unauthorized'));
      expect(failure.originalException, equals(exception));
      expect(failure.toString(), contains('AuthFailure'));
    });

    test('RateLimitFailure construction and properties', () {
      final exception = Exception('Too many requests');
      const duration = Duration(seconds: 60);
      final failure = RateLimitFailure(
        message: 'Rate limit exceeded',
        retryAfter: duration,
        originalException: exception,
      );

      expect(failure.message, equals('Rate limit exceeded'));
      expect(failure.retryAfter, equals(duration));
      expect(failure.originalException, equals(exception));
      expect(failure.toString(), contains('RateLimitFailure'));
      expect(failure.toString(), contains('retryAfter: 0:01:00.000000'));
    });

    test('ParseFailure construction and properties', () {
      final exception = Exception('Invalid JSON');
      final failure = ParseFailure(
        message: 'Failed to parse object',
        originalException: exception,
      );

      expect(failure.message, equals('Failed to parse object'));
      expect(failure.originalException, equals(exception));
      expect(failure.toString(), contains('ParseFailure'));
    });

    test('UnknownFailure construction and properties', () {
      final exception = Exception('Unknown bug');
      final failure = UnknownFailure(
        message: 'Something went wrong',
        originalException: exception,
      );

      expect(failure.message, equals('Something went wrong'));
      expect(failure.originalException, equals(exception));
      expect(failure.toString(), contains('UnknownFailure'));
    });
  });
}
