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
    required int boredom,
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
    String? back,
    String? paws,
    String? hand,
    String? neck,
  }) = _EquippedCosmeticsDto;

  factory EquippedCosmeticsDto.fromJson(Map<String, dynamic> json) =>
      _$EquippedCosmeticsDtoFromJson(json);
}

/// ---------------- DNA DTO ----------------

@freezed
abstract class PetDnaDto with _$PetDnaDto {
  const factory PetDnaDto({
    required int dnaVersion,
    required PetMorphologyDto morphology,
    required PetFaceDnaDto face,
    required PetAppearanceDto appearance,
  }) = _PetDnaDto;

  factory PetDnaDto.fromJson(Map<String, dynamic> json) => _$PetDnaDtoFromJson(json);
}

@freezed
abstract class PetAppearanceDto with _$PetAppearanceDto {
  const factory PetAppearanceDto({
    required int paletteId,
    @Default(0) int patternId,
    required int appearanceSeed,
    @Default(0) int blushId,
    @Default(1) int styleVersion,
  }) = _PetAppearanceDto;

  factory PetAppearanceDto.fromJson(Map<String, dynamic> json) =>
      _$PetAppearanceDtoFromJson(json);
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
