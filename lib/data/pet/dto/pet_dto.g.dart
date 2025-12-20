// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PetDto _$PetDtoFromJson(Map<String, dynamic> json) => _PetDto(
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  id: json['id'] as String,
  seed: (json['seed'] as num).toInt(),
  dna: PetDnaDto.fromJson(json['dna'] as Map<String, dynamic>),
  createdAt: DateTime.parse(json['createdAt'] as String),
  lastSeenAt: DateTime.parse(json['lastSeenAt'] as String),
  states: PetStatesDto.fromJson(json['states'] as Map<String, dynamic>),
  lifecycle: PetLifecycleDto.fromJson(
    json['lifecycle'] as Map<String, dynamic>,
  ),
  cosmetics: EquippedCosmeticsDto.fromJson(
    json['cosmetics'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PetDtoToJson(_PetDto instance) => <String, dynamic>{
  'schemaVersion': instance.schemaVersion,
  'id': instance.id,
  'seed': instance.seed,
  'dna': instance.dna,
  'createdAt': instance.createdAt.toIso8601String(),
  'lastSeenAt': instance.lastSeenAt.toIso8601String(),
  'states': instance.states,
  'lifecycle': instance.lifecycle,
  'cosmetics': instance.cosmetics,
};

_PetStatesDto _$PetStatesDtoFromJson(Map<String, dynamic> json) =>
    _PetStatesDto(
      hunger: (json['hunger'] as num).toInt(),
      dirtiness: (json['dirtiness'] as num).toInt(),
      sleepiness: (json['sleepiness'] as num).toInt(),
      happiness: (json['happiness'] as num).toInt(),
      energy: (json['energy'] as num).toInt(),
      isSick: json['isSick'] as bool,
    );

Map<String, dynamic> _$PetStatesDtoToJson(_PetStatesDto instance) =>
    <String, dynamic>{
      'hunger': instance.hunger,
      'dirtiness': instance.dirtiness,
      'sleepiness': instance.sleepiness,
      'happiness': instance.happiness,
      'energy': instance.energy,
      'isSick': instance.isSick,
    };

_PetLifecycleDto _$PetLifecycleDtoFromJson(Map<String, dynamic> json) =>
    _PetLifecycleDto(
      status: json['status'] as String,
      awaySince: json['awaySince'] == null
          ? null
          : DateTime.parse(json['awaySince'] as String),
      returnsCount: (json['returnsCount'] as num).toInt(),
    );

Map<String, dynamic> _$PetLifecycleDtoToJson(_PetLifecycleDto instance) =>
    <String, dynamic>{
      'status': instance.status,
      'awaySince': instance.awaySince?.toIso8601String(),
      'returnsCount': instance.returnsCount,
    };

_EquippedCosmeticsDto _$EquippedCosmeticsDtoFromJson(
  Map<String, dynamic> json,
) => _EquippedCosmeticsDto(
  head: json['head'] as String?,
  face: json['face'] as String?,
  neck: json['neck'] as String?,
  back: json['back'] as String?,
  hand: json['hand'] as String?,
);

Map<String, dynamic> _$EquippedCosmeticsDtoToJson(
  _EquippedCosmeticsDto instance,
) => <String, dynamic>{
  'head': instance.head,
  'face': instance.face,
  'neck': instance.neck,
  'back': instance.back,
  'hand': instance.hand,
};

_PetDnaDto _$PetDnaDtoFromJson(Map<String, dynamic> json) => _PetDnaDto(
  dnaVersion: (json['dnaVersion'] as num).toInt(),
  palette: PetColorPaletteDto.fromJson(json['palette'] as Map<String, dynamic>),
  morphology: PetMorphologyDto.fromJson(
    json['morphology'] as Map<String, dynamic>,
  ),
  face: PetFaceDnaDto.fromJson(json['face'] as Map<String, dynamic>),
  pattern: PetPatternDnaDto.fromJson(json['pattern'] as Map<String, dynamic>),
  style: PetRenderStyleDto.fromJson(json['style'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PetDnaDtoToJson(_PetDnaDto instance) =>
    <String, dynamic>{
      'dnaVersion': instance.dnaVersion,
      'palette': instance.palette,
      'morphology': instance.morphology,
      'face': instance.face,
      'pattern': instance.pattern,
      'style': instance.style,
    };

_PetColorPaletteDto _$PetColorPaletteDtoFromJson(Map<String, dynamic> json) =>
    _PetColorPaletteDto(
      base: (json['base'] as num).toInt(),
      secondary: (json['secondary'] as num).toInt(),
      accent: (json['accent'] as num).toInt(),
      belly: (json['belly'] as num).toInt(),
      muzzle: (json['muzzle'] as num).toInt(),
      blush: (json['blush'] as num).toInt(),
      eyeSclera: (json['eyeSclera'] as num).toInt(),
      pupil: (json['pupil'] as num).toInt(),
      pattern: (json['pattern'] as num).toInt(),
    );

Map<String, dynamic> _$PetColorPaletteDtoToJson(_PetColorPaletteDto instance) =>
    <String, dynamic>{
      'base': instance.base,
      'secondary': instance.secondary,
      'accent': instance.accent,
      'belly': instance.belly,
      'muzzle': instance.muzzle,
      'blush': instance.blush,
      'eyeSclera': instance.eyeSclera,
      'pupil': instance.pupil,
      'pattern': instance.pattern,
    };

_PetRenderStyleDto _$PetRenderStyleDtoFromJson(Map<String, dynamic> json) =>
    _PetRenderStyleDto(
      outlineStrength: (json['outlineStrength'] as num).toDouble(),
      shadowStrength: (json['shadowStrength'] as num).toDouble(),
      highlightStrength: (json['highlightStrength'] as num).toDouble(),
      blushStrength: (json['blushStrength'] as num).toDouble(),
      detailLevel: (json['detailLevel'] as num).toInt(),
    );

Map<String, dynamic> _$PetRenderStyleDtoToJson(_PetRenderStyleDto instance) =>
    <String, dynamic>{
      'outlineStrength': instance.outlineStrength,
      'shadowStrength': instance.shadowStrength,
      'highlightStrength': instance.highlightStrength,
      'blushStrength': instance.blushStrength,
      'detailLevel': instance.detailLevel,
    };

_PetMorphologyDto _$PetMorphologyDtoFromJson(Map<String, dynamic> json) =>
    _PetMorphologyDto(
      bodyShape: json['bodyShape'] as String,
      headScale: (json['headScale'] as num).toDouble(),
      chubbiness: (json['chubbiness'] as num).toDouble(),
      earType: json['earType'] as String,
      earSize: (json['earSize'] as num).toDouble(),
      earAngle: (json['earAngle'] as num).toDouble(),
      pawType: json['pawType'] as String,
      limbLength: (json['limbLength'] as num).toDouble(),
      limbThickness: (json['limbThickness'] as num).toDouble(),
      tailType: json['tailType'] as String,
      tailLength: (json['tailLength'] as num).toDouble(),
      tailCurl: (json['tailCurl'] as num).toDouble(),
    );

Map<String, dynamic> _$PetMorphologyDtoToJson(_PetMorphologyDto instance) =>
    <String, dynamic>{
      'bodyShape': instance.bodyShape,
      'headScale': instance.headScale,
      'chubbiness': instance.chubbiness,
      'earType': instance.earType,
      'earSize': instance.earSize,
      'earAngle': instance.earAngle,
      'pawType': instance.pawType,
      'limbLength': instance.limbLength,
      'limbThickness': instance.limbThickness,
      'tailType': instance.tailType,
      'tailLength': instance.tailLength,
      'tailCurl': instance.tailCurl,
    };

_PetFaceDnaDto _$PetFaceDnaDtoFromJson(Map<String, dynamic> json) =>
    _PetFaceDnaDto(
      eyeType: json['eyeType'] as String,
      eyeSize: (json['eyeSize'] as num).toDouble(),
      eyeSpacing: (json['eyeSpacing'] as num).toDouble(),
      eyeTilt: (json['eyeTilt'] as num).toDouble(),
      noseType: json['noseType'] as String,
      mouthType: json['mouthType'] as String,
      cheekType: json['cheekType'] as String,
      muzzleType: json['muzzleType'] as String,
      muzzleSize: (json['muzzleSize'] as num).toDouble(),
    );

Map<String, dynamic> _$PetFaceDnaDtoToJson(_PetFaceDnaDto instance) =>
    <String, dynamic>{
      'eyeType': instance.eyeType,
      'eyeSize': instance.eyeSize,
      'eyeSpacing': instance.eyeSpacing,
      'eyeTilt': instance.eyeTilt,
      'noseType': instance.noseType,
      'mouthType': instance.mouthType,
      'cheekType': instance.cheekType,
      'muzzleType': instance.muzzleType,
      'muzzleSize': instance.muzzleSize,
    };

_PetPatternDnaDto _$PetPatternDnaDtoFromJson(Map<String, dynamic> json) =>
    _PetPatternDnaDto(
      patternType: json['patternType'] as String,
      density: (json['density'] as num).toDouble(),
      scale: (json['scale'] as num).toDouble(),
      seedOffset: (json['seedOffset'] as num).toInt(),
    );

Map<String, dynamic> _$PetPatternDnaDtoToJson(_PetPatternDnaDto instance) =>
    <String, dynamic>{
      'patternType': instance.patternType,
      'density': instance.density,
      'scale': instance.scale,
      'seedOffset': instance.seedOffset,
    };
