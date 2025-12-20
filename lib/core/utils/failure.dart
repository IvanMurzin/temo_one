import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const Failure._();

  const factory Failure.storage({
    required String message,
    String? key,
    Object? cause,
    StackTrace? stackTrace,
  }) = StorageFailure;

  const factory Failure.unexpected({
    required String message,
    Object? cause,
    StackTrace? stackTrace,
  }) = UnexpectedFailure;

  String get debugLabel => when(
    storage: (message, key, cause, stackTrace) =>
        'StorageFailure(message=$message, key=$key, cause=$cause)',
    unexpected: (message, cause, stackTrace) => 'UnexpectedFailure(message=$message, cause=$cause)',
  );
}
