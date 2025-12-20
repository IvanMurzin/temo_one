import "package:freezed_annotation/freezed_annotation.dart";

part "pet_anim_params.freezed.dart";

@freezed
abstract class PetAnimParams with _$PetAnimParams {
  const factory PetAnimParams({
    required double idleT, // 0..1 (idle animation phase)
    required double bob,
    required double breath,
    required double blink,
  }) = _PetAnimParams;
}
