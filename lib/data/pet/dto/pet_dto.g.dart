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
      boredom: (json['boredom'] as num).toInt(),
      isSick: json['isSick'] as bool,
    );

Map<String, dynamic> _$PetStatesDtoToJson(_PetStatesDto instance) =>
    <String, dynamic>{
      'hunger': instance.hunger,
      'dirtiness': instance.dirtiness,
      'boredom': instance.boredom,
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
  back: json['back'] as String?,
  paws: json['paws'] as String?,
  hand: json['hand'] as String?,
  neck: json['neck'] as String?,
);

Map<String, dynamic> _$EquippedCosmeticsDtoToJson(
  _EquippedCosmeticsDto instance,
) => <String, dynamic>{
  'head': instance.head,
  'face': instance.face,
  'back': instance.back,
  'paws': instance.paws,
  'hand': instance.hand,
  'neck': instance.neck,
};

_PetDnaDto _$PetDnaDtoFromJson(Map<String, dynamic> json) => _PetDnaDto(
  dnaVersion: (json['dnaVersion'] as num).toInt(),
  morphology: PetMorphologyDto.fromJson(
    json['morphology'] as Map<String, dynamic>,
  ),
  face: PetFaceDnaDto.fromJson(json['face'] as Map<String, dynamic>),
  appearance: PetAppearanceDto.fromJson(
    json['appearance'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PetDnaDtoToJson(_PetDnaDto instance) =>
    <String, dynamic>{
      'dnaVersion': instance.dnaVersion,
      'morphology': instance.morphology,
      'face': instance.face,
      'appearance': instance.appearance,
    };

_PetAppearanceDto _$PetAppearanceDtoFromJson(Map<String, dynamic> json) =>
    _PetAppearanceDto(
      paletteId: (json['paletteId'] as num).toInt(),
      patternId: (json['patternId'] as num?)?.toInt() ?? 0,
      appearanceSeed: (json['appearanceSeed'] as num).toInt(),
      blushId: (json['blushId'] as num?)?.toInt() ?? 0,
      styleVersion: (json['styleVersion'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$PetAppearanceDtoToJson(_PetAppearanceDto instance) =>
    <String, dynamic>{
      'paletteId': instance.paletteId,
      'patternId': instance.patternId,
      'appearanceSeed': instance.appearanceSeed,
      'blushId': instance.blushId,
      'styleVersion': instance.styleVersion,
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
