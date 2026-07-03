sealed class AppFailure {
  final String message;
  const AppFailure(this.message);
}

class NetworkFailure extends AppFailure {
  final int? statusCode;
  final Object? originalException;

  const NetworkFailure({
    required String message,
    this.statusCode,
    this.originalException,
  }) : super(message);

  @override
  String toString() => 'NetworkFailure(message: $message, statusCode: $statusCode)';
}

class NotFoundFailure extends AppFailure {
  const NotFoundFailure(String message) : super(message);

  @override
  String toString() => 'NotFoundFailure(message: $message)';
}

class CacheFailure extends AppFailure {
  final Object? originalException;

  const CacheFailure({
    required String message,
    this.originalException,
  }) : super(message);

  @override
  String toString() => 'CacheFailure(message: $message)';
}

class AuthFailure extends AppFailure {
  final Object? originalException;

  const AuthFailure({
    required String message,
    this.originalException,
  }) : super(message);

  @override
  String toString() => 'AuthFailure(message: $message)';
}

class RateLimitFailure extends AppFailure {
  final Duration? retryAfter;
  final Object? originalException;

  const RateLimitFailure({
    required String message,
    this.retryAfter,
    this.originalException,
  }) : super(message);

  @override
  String toString() => 'RateLimitFailure(message: $message, retryAfter: $retryAfter)';
}

class ParseFailure extends AppFailure {
  final Object? originalException;

  const ParseFailure({
    required String message,
    this.originalException,
  }) : super(message);

  @override
  String toString() => 'ParseFailure(message: $message)';
}

class UnknownFailure extends AppFailure {
  final Object originalException;

  const UnknownFailure({
    required String message,
    required this.originalException,
  }) : super(message);

  @override
  String toString() => 'UnknownFailure(message: $message, originalException: $originalException)';
}
