import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet_id.freezed.dart';

@freezed
abstract class PetId with _$PetId {
  const PetId._();

  /// One user = one pet, so we can keep a constant id by default.
  const factory PetId.primary() = _PrimaryPetId;

  /// For future (if slots/multiple pets appear).
  const factory PetId.custom(String value) = _CustomPetId;

  String get asString => when(primary: () => 'primary', custom: (v) => v);
}
