// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_config_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameConfigDto _$GameConfigDtoFromJson(Map<String, dynamic> json) =>
    _GameConfigDto(
      decay: DecayConfigDto.fromJson(json['decay'] as Map<String, dynamic>),
      thresholds: ThresholdsConfigDto.fromJson(
        json['thresholds'] as Map<String, dynamic>,
      ),
      limits: LimitsConfigDto.fromJson(json['limits'] as Map<String, dynamic>),
      rewards: RewardsConfigDto.fromJson(
        json['rewards'] as Map<String, dynamic>,
      ),
      shop: ShopConfigDto.fromJson(json['shop'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GameConfigDtoToJson(_GameConfigDto instance) =>
    <String, dynamic>{
      'decay': instance.decay,
      'thresholds': instance.thresholds,
      'limits': instance.limits,
      'rewards': instance.rewards,
      'shop': instance.shop,
    };

_DecayConfigDto _$DecayConfigDtoFromJson(Map<String, dynamic> json) =>
    _DecayConfigDto(
      hungerPerHour: (json['hungerPerHour'] as num?)?.toDouble() ?? 5.0,
      dirtinessPerHour: (json['dirtinessPerHour'] as num?)?.toDouble() ?? 3.0,
      sleepinessPerHour: (json['sleepinessPerHour'] as num?)?.toDouble() ?? 4.0,
      happinessPerHour: (json['happinessPerHour'] as num?)?.toDouble() ?? 2.0,
      energyPerHour: (json['energyPerHour'] as num?)?.toDouble() ?? 3.0,
    );

Map<String, dynamic> _$DecayConfigDtoToJson(_DecayConfigDto instance) =>
    <String, dynamic>{
      'hungerPerHour': instance.hungerPerHour,
      'dirtinessPerHour': instance.dirtinessPerHour,
      'sleepinessPerHour': instance.sleepinessPerHour,
      'happinessPerHour': instance.happinessPerHour,
      'energyPerHour': instance.energyPerHour,
    };

_ThresholdsConfigDto _$ThresholdsConfigDtoFromJson(
  Map<String, dynamic> json,
) => _ThresholdsConfigDto(
  isHungry: (json['isHungry'] as num?)?.toInt() ?? 60,
  isDirty: (json['isDirty'] as num?)?.toInt() ?? 60,
  isSleepy: (json['isSleepy'] as num?)?.toInt() ?? 60,
  dirtinessRenderStart: (json['dirtinessRenderStart'] as num?)?.toInt() ?? 35,
  hungerRenderStart: (json['hungerRenderStart'] as num?)?.toInt() ?? 55,
  sleepinessRenderStart: (json['sleepinessRenderStart'] as num?)?.toInt() ?? 60,
);

Map<String, dynamic> _$ThresholdsConfigDtoToJson(
  _ThresholdsConfigDto instance,
) => <String, dynamic>{
  'isHungry': instance.isHungry,
  'isDirty': instance.isDirty,
  'isSleepy': instance.isSleepy,
  'dirtinessRenderStart': instance.dirtinessRenderStart,
  'hungerRenderStart': instance.hungerRenderStart,
  'sleepinessRenderStart': instance.sleepinessRenderStart,
};

_LimitsConfigDto _$LimitsConfigDtoFromJson(Map<String, dynamic> json) =>
    _LimitsConfigDto(
      min: (json['min'] as num?)?.toInt() ?? 0,
      max: (json['max'] as num?)?.toInt() ?? 100,
      defaultHappiness: (json['defaultHappiness'] as num?)?.toInt() ?? 80,
      defaultEnergy: (json['defaultEnergy'] as num?)?.toInt() ?? 80,
      maxProgressHours: (json['maxProgressHours'] as num?)?.toInt() ?? 24,
    );

Map<String, dynamic> _$LimitsConfigDtoToJson(_LimitsConfigDto instance) =>
    <String, dynamic>{
      'min': instance.min,
      'max': instance.max,
      'defaultHappiness': instance.defaultHappiness,
      'defaultEnergy': instance.defaultEnergy,
      'maxProgressHours': instance.maxProgressHours,
    };

_RewardsConfigDto _$RewardsConfigDtoFromJson(Map<String, dynamic> json) =>
    _RewardsConfigDto(
      minigameBase: (json['minigameBase'] as num?)?.toInt() ?? 10,
      rewardedAdBase: (json['rewardedAdBase'] as num?)?.toInt() ?? 25,
    );

Map<String, dynamic> _$RewardsConfigDtoToJson(_RewardsConfigDto instance) =>
    <String, dynamic>{
      'minigameBase': instance.minigameBase,
      'rewardedAdBase': instance.rewardedAdBase,
    };

_ShopConfigDto _$ShopConfigDtoFromJson(Map<String, dynamic> json) =>
    _ShopConfigDto(
      accessoryPrices:
          (json['accessoryPrices'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
    );

Map<String, dynamic> _$ShopConfigDtoToJson(_ShopConfigDto instance) =>
    <String, dynamic>{'accessoryPrices': instance.accessoryPrices};
