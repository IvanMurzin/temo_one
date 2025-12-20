import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet_seed.freezed.dart';

@freezed
abstract class PetSeed with _$PetSeed {
  const PetSeed._();

  /// Store as signed int, but guarantee non-negative (easier for RNG).
  const factory PetSeed(int value) = _PetSeed;

  bool get isValid => value >= 0;

  PetSeed normalized() => PetSeed(value < 0 ? -value : value);
}
