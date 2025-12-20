import 'package:freezed_annotation/freezed_annotation.dart';

import 'failure.dart';

part 'result.freezed.dart';

@freezed
sealed class Result<T> with _$Result<T> {
  const Result._();

  const factory Result.ok(T data) = Ok<T>;
  const factory Result.err(Failure failure) = Err<T>;

  bool get isOk => maybeWhen(ok: (_) => true, orElse: () => false);
  bool get isErr => !isOk;

  R fold<R>(R Function(T data) onOk, R Function(Failure f) onErr) => when(ok: onOk, err: onErr);

  Result<R> map<R>(R Function(T data) f) =>
      when(ok: (data) => Result.ok(f(data)), err: (failure) => Result.err(failure));

  Result<R> flatMap<R>(Result<R> Function(T data) f) =>
      when(ok: (data) => f(data), err: (failure) => Result.err(failure));
}

typedef AsyncResult<T> = Future<Result<T>>;
