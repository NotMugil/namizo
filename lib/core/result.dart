sealed class Result<T, F> {
  const Result();

  bool get isOk;
  bool get isErr;

  R fold<R>(R Function(T value) onOk, R Function(F failure) onErr);

  Result<U, F> map<U>(U Function(T value) transform);

  Result<U, F> flatMap<U>(Result<U, F> Function(T value) transform);

  Result<U, F> andThen<U>(Result<U, F> Function(T value) transform) => flatMap(transform);
}

class Ok<T, F> extends Result<T, F> {
  final T value;
  const Ok(this.value);

  @override
  bool get isOk => true;

  @override
  bool get isErr => false;

  @override
  R fold<R>(R Function(T value) onOk, R Function(F failure) onErr) => onOk(value);

  @override
  Result<U, F> map<U>(U Function(T value) transform) => Ok<U, F>(transform(value));

  @override
  Result<U, F> flatMap<U>(Result<U, F> Function(T value) transform) => transform(value);

  @override
  bool operator ==(Object other) => other is Ok<T, F> && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Ok($value)';
}

class Err<T, F> extends Result<T, F> {
  final F failure;
  const Err(this.failure);

  @override
  bool get isOk => false;

  @override
  bool get isErr => true;

  @override
  R fold<R>(R Function(T value) onOk, R Function(F failure) onErr) => onErr(failure);

  @override
  Result<U, F> map<U>(U Function(T value) transform) => Err<U, F>(failure);

  @override
  Result<U, F> flatMap<U>(Result<U, F> Function(T value) transform) => Err<U, F>(failure);

  @override
  bool operator ==(Object other) => other is Err<T, F> && other.failure == failure;

  @override
  int get hashCode => failure.hashCode;

  @override
  String toString() => 'Err($failure)';
}
