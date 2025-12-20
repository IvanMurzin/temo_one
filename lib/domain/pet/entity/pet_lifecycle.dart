import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet_lifecycle.freezed.dart';

enum PetLifecycleStatus {
  active,
  away, // "away", but always can be returned honestly (later logic)
}

@freezed
abstract class PetLifecycle with _$PetLifecycle {
  const PetLifecycle._();

  const factory PetLifecycle({
    @Default(PetLifecycleStatus.active) PetLifecycleStatus status,

    /// When pet "away" (if away).
    DateTime? awaySince,

    /// How many times returned (for balance/analytics later).
    @Default(0) int returnsCount,
  }) = _PetLifecycle;
}
