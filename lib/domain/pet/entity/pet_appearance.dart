import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet_appearance.freezed.dart';

/// Appearance configuration for pet (palette, pattern, blush, style).
/// Separated from morphology/face for easier customization.
@freezed
abstract class PetAppearance with _$PetAppearance {
  const PetAppearance._();

  const factory PetAppearance({
    /// Palette ID (deterministic from seed)
    required int paletteId,

    /// Pattern ID (0 = none)
    @Default(0) int patternId,

    /// Seed for pattern distribution/appearance variations
    required int appearanceSeed,

    /// Blush ID (0 = none)
    @Default(0) int blushId,

    /// Style version (for future style system changes)
    @Default(1) int styleVersion,
  }) = _PetAppearance;
}


