import 'package:freezed_annotation/freezed_annotation.dart';

import 'pet_appearance.dart';

part 'pet_dna.freezed.dart';

/// --- High-level enums: body shapes ---

enum BodyShape { blob, egg, bean, cat, bear }

enum EarType { triangle, leaf, bunny, cat, floppy }

enum EyeType { round, oval, sleepy, sparkle }

enum NoseType { dot, triangle }

enum MouthType { smile, o, kitty, grin }

enum CheekType { none, blush, spots }

enum MuzzleType { none, oval, puffy }

enum PawType { simple, toes, bear }

enum TailType { none, short, long, fluffy, curl }

enum PatternType { none, spots, stripes, speckles, gradient }

/// --- Morphology / face ---

@freezed
abstract class PetMorphology with _$PetMorphology {
  const PetMorphology._();

  const factory PetMorphology({
    @Default(BodyShape.blob) BodyShape bodyShape,

    /// "mukha": big head (1.0 normal, 1.2 cuter)
    @Default(1.15) double headScale,

    @Default(1.0) double chubbiness,

    @Default(EarType.triangle) EarType earType,
    @Default(1.0) double earSize,

    /// -1..1 ear tilt
    @Default(0.0) double earAngle,

    /// paws
    @Default(PawType.simple) PawType pawType,
    @Default(1.0) double limbLength,
    @Default(1.0) double limbThickness,

    /// tail
    @Default(TailType.short) TailType tailType,
    @Default(1.0) double tailLength,

    /// 0..1 degree of "curl"
    @Default(0.2) double tailCurl,
  }) = _PetMorphology;
}

@freezed
abstract class PetFaceDna with _$PetFaceDna {
  const PetFaceDna._();

  const factory PetFaceDna({
    @Default(EyeType.round) EyeType eyeType,
    @Default(1.0) double eyeSize,

    /// 0.8..1.2 distance between eyes
    @Default(1.0) double eyeSpacing,

    /// -1..1 eye tilt
    @Default(0.0) double eyeTilt,

    @Default(NoseType.dot) NoseType noseType,
    @Default(MouthType.smile) MouthType mouthType,

    @Default(CheekType.blush) CheekType cheekType,
    @Default(MuzzleType.oval) MuzzleType muzzleType,

    /// 0..1 how big the "muzzle" (oval muzzle)
    @Default(0.6) double muzzleSize,
  }) = _PetFaceDna;
}

/// --- Root DNA ---

@freezed
abstract class PetDna with _$PetDna {
  const PetDna._();

  const factory PetDna({
    /// Important for migrations: change generator — increase version.
    @Default(1) int dnaVersion,

    required PetMorphology morphology,
    required PetFaceDna face,
    required PetAppearance appearance,
  }) = _PetDna;
}
