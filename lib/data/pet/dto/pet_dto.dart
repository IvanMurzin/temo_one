import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet_dto.freezed.dart';
part 'pet_dto.g.dart';

@freezed
abstract class PetDto with _$PetDto {
  const factory PetDto({
    required int schemaVersion,
    required String id,
    required int seed,
    required PetDnaDto dna,
    required DateTime createdAt,
    required DateTime lastSeenAt,
    required PetStatesDto states,
    required PetLifecycleDto lifecycle,
    required EquippedCosmeticsDto cosmetics,
  }) = _PetDto;

  factory PetDto.fromJson(Map<String, dynamic> json) => _$PetDtoFromJson(json);
}

@freezed
abstract class PetStatesDto with _$PetStatesDto {
  const factory PetStatesDto({
    required int hunger,
    required int dirtiness,
    required int sleepiness,
    required int happiness,
    required int energy,
    required bool isSick,
  }) = _PetStatesDto;

  factory PetStatesDto.fromJson(Map<String, dynamic> json) => _$PetStatesDtoFromJson(json);
}

@freezed
abstract class PetLifecycleDto with _$PetLifecycleDto {
  const factory PetLifecycleDto({
    required String status, // PetLifecycleStatus.name
    DateTime? awaySince,
    required int returnsCount,
  }) = _PetLifecycleDto;

  factory PetLifecycleDto.fromJson(Map<String, dynamic> json) => _$PetLifecycleDtoFromJson(json);
}

@freezed
abstract class EquippedCosmeticsDto with _$EquippedCosmeticsDto {
  const factory EquippedCosmeticsDto({
    String? head,
    String? face,
    String? neck,
    String? back,
    String? hand,
  }) = _EquippedCosmeticsDto;

  factory EquippedCosmeticsDto.fromJson(Map<String, dynamic> json) =>
      _$EquippedCosmeticsDtoFromJson(json);
}

/// ---------------- DNA DTO ----------------

@freezed
abstract class PetDnaDto with _$PetDnaDto {
  const factory PetDnaDto({
    required int dnaVersion,
    required PetColorPaletteDto palette,
    required PetMorphologyDto morphology,
    required PetFaceDnaDto face,
    required PetPatternDnaDto pattern,
    required PetRenderStyleDto style,
  }) = _PetDnaDto;

  factory PetDnaDto.fromJson(Map<String, dynamic> json) => _$PetDnaDtoFromJson(json);
}

@freezed
abstract class PetColorPaletteDto with _$PetColorPaletteDto {
  const factory PetColorPaletteDto({
    required int base,
    required int secondary,
    required int accent,
    required int belly,
    required int muzzle,
    required int blush,
    required int eyeSclera,
    required int pupil,
    required int pattern,
  }) = _PetColorPaletteDto;

  factory PetColorPaletteDto.fromJson(Map<String, dynamic> json) =>
      _$PetColorPaletteDtoFromJson(json);
}

@freezed
abstract class PetRenderStyleDto with _$PetRenderStyleDto {
  const factory PetRenderStyleDto({
    required double outlineStrength,
    required double shadowStrength,
    required double highlightStrength,
    required double blushStrength,
    required int detailLevel,
  }) = _PetRenderStyleDto;

  factory PetRenderStyleDto.fromJson(Map<String, dynamic> json) =>
      _$PetRenderStyleDtoFromJson(json);
}

@freezed
abstract class PetMorphologyDto with _$PetMorphologyDto {
  const factory PetMorphologyDto({
    required String bodyShape,
    required double headScale,
    required double chubbiness,
    required String earType,
    required double earSize,
    required double earAngle,
    required String pawType,
    required double limbLength,
    required double limbThickness,
    required String tailType,
    required double tailLength,
    required double tailCurl,
  }) = _PetMorphologyDto;

  factory PetMorphologyDto.fromJson(Map<String, dynamic> json) => _$PetMorphologyDtoFromJson(json);
}

@freezed
abstract class PetFaceDnaDto with _$PetFaceDnaDto {
  const factory PetFaceDnaDto({
    required String eyeType,
    required double eyeSize,
    required double eyeSpacing,
    required double eyeTilt,
    required String noseType,
    required String mouthType,
    required String cheekType,
    required String muzzleType,
    required double muzzleSize,
  }) = _PetFaceDnaDto;

  factory PetFaceDnaDto.fromJson(Map<String, dynamic> json) => _$PetFaceDnaDtoFromJson(json);
}

@freezed
abstract class PetPatternDnaDto with _$PetPatternDnaDto {
  const factory PetPatternDnaDto({
    required String patternType,
    required double density,
    required double scale,
    required int seedOffset,
  }) = _PetPatternDnaDto;

  factory PetPatternDnaDto.fromJson(Map<String, dynamic> json) => _$PetPatternDnaDtoFromJson(json);
}
