import 'package:flutter_test/flutter_test.dart';
import 'package:namizo/core/result.dart';

void main() {
  group('Result', () {
    test('Ok wrap and properties', () {
      const result = Ok<int, String>(42);
      expect(result.isOk, isTrue);
      expect(result.isErr, isFalse);
      expect(result.value, equals(42));
    });

    test('Err wrap and properties', () {
      const result = Err<int, String>('failure');
      expect(result.isOk, isFalse);
      expect(result.isErr, isTrue);
      expect(result.failure, equals('failure'));
    });

    test('fold on Ok', () {
      const Result<int, String> result = Ok(42);
      final value = result.fold(
        (val) => val * 2,
        (fail) => 0,
      );
      expect(value, equals(84));
    });

    test('fold on Err', () {
      const Result<int, String> result = Err('failure');
      final value = result.fold(
        (val) => val * 2,
        (fail) => -1,
      );
      expect(value, equals(-1));
    });

    test('map on Ok', () {
      const Result<int, String> result = Ok(21);
      final mapped = result.map((val) => val * 2);
      expect(mapped, equals(const Ok<int, String>(42)));
    });

    test('map on Err', () {
      const Result<int, String> result = Err('failure');
      final mapped = result.map((val) => val * 2);
      expect(mapped, equals(const Err<int, String>('failure')));
    });

    test('flatMap on Ok', () {
      const Result<int, String> result = Ok(21);
      final flatMapped = result.flatMap((val) => Ok<int, String>(val * 2));
      expect(flatMapped, equals(const Ok<int, String>(42)));
    });

    test('flatMap on Err', () {
      const Result<int, String> result = Err('failure');
      final flatMapped = result.flatMap((val) => Ok<int, String>(val * 2));
      expect(flatMapped, equals(const Err<int, String>('failure')));
    });

    test('andThen on Ok', () {
      const Result<int, String> result = Ok(21);
      final next = result.andThen((val) => Ok<int, String>(val * 2));
      expect(next, equals(const Ok<int, String>(42)));
    });

    test('pattern matching with switch expressions', () {
      const Result<int, String> success = Ok(42);
      final successMsg = switch (success) {
        Ok(:final value) => 'Value: $value',
        Err(:final failure) => 'Failure: $failure',
      };
      expect(successMsg, equals('Value: 42'));

      const Result<int, String> failure = Err('fail');
      final failureMsg = switch (failure) {
        Ok(:final value) => 'Value: $value',
        Err(:final failure) => 'Failure: $failure',
      };
      expect(failureMsg, equals('Failure: fail'));
    });
  });
}
