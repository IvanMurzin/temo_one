// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameConfig _$GameConfigFromJson(Map<String, dynamic> json) => _GameConfig(
  decay: DecayConfig.fromJson(json['decay'] as Map<String, dynamic>),
  thresholds: ThresholdsConfig.fromJson(
    json['thresholds'] as Map<String, dynamic>,
  ),
  limits: LimitsConfig.fromJson(json['limits'] as Map<String, dynamic>),
  rewards: RewardsConfig.fromJson(json['rewards'] as Map<String, dynamic>),
  shop: ShopConfig.fromJson(json['shop'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GameConfigToJson(_GameConfig instance) =>
    <String, dynamic>{
      'decay': instance.decay,
      'thresholds': instance.thresholds,
      'limits': instance.limits,
      'rewards': instance.rewards,
      'shop': instance.shop,
    };

_DecayConfig _$DecayConfigFromJson(Map<String, dynamic> json) => _DecayConfig(
  hungerPerHour: (json['hungerPerHour'] as num?)?.toDouble() ?? 5.0,
  dirtinessPerHour: (json['dirtinessPerHour'] as num?)?.toDouble() ?? 3.0,
  sleepinessPerHour: (json['sleepinessPerHour'] as num?)?.toDouble() ?? 4.0,
  happinessPerHour: (json['happinessPerHour'] as num?)?.toDouble() ?? 2.0,
  energyPerHour: (json['energyPerHour'] as num?)?.toDouble() ?? 3.0,
);

Map<String, dynamic> _$DecayConfigToJson(_DecayConfig instance) =>
    <String, dynamic>{
      'hungerPerHour': instance.hungerPerHour,
      'dirtinessPerHour': instance.dirtinessPerHour,
      'sleepinessPerHour': instance.sleepinessPerHour,
      'happinessPerHour': instance.happinessPerHour,
      'energyPerHour': instance.energyPerHour,
    };

_ThresholdsConfig _$ThresholdsConfigFromJson(
  Map<String, dynamic> json,
) => _ThresholdsConfig(
  isHungry: (json['isHungry'] as num?)?.toInt() ?? 60,
  isDirty: (json['isDirty'] as num?)?.toInt() ?? 60,
  isSleepy: (json['isSleepy'] as num?)?.toInt() ?? 60,
  dirtinessRenderStart: (json['dirtinessRenderStart'] as num?)?.toInt() ?? 35,
  hungerRenderStart: (json['hungerRenderStart'] as num?)?.toInt() ?? 55,
  sleepinessRenderStart: (json['sleepinessRenderStart'] as num?)?.toInt() ?? 60,
);

Map<String, dynamic> _$ThresholdsConfigToJson(_ThresholdsConfig instance) =>
    <String, dynamic>{
      'isHungry': instance.isHungry,
      'isDirty': instance.isDirty,
      'isSleepy': instance.isSleepy,
      'dirtinessRenderStart': instance.dirtinessRenderStart,
      'hungerRenderStart': instance.hungerRenderStart,
      'sleepinessRenderStart': instance.sleepinessRenderStart,
    };

_LimitsConfig _$LimitsConfigFromJson(Map<String, dynamic> json) =>
    _LimitsConfig(
      min: (json['min'] as num?)?.toInt() ?? 0,
      max: (json['max'] as num?)?.toInt() ?? 100,
      defaultHappiness: (json['defaultHappiness'] as num?)?.toInt() ?? 80,
      defaultEnergy: (json['defaultEnergy'] as num?)?.toInt() ?? 80,
      maxProgressHours: (json['maxProgressHours'] as num?)?.toInt() ?? 24,
    );

Map<String, dynamic> _$LimitsConfigToJson(_LimitsConfig instance) =>
    <String, dynamic>{
      'min': instance.min,
      'max': instance.max,
      'defaultHappiness': instance.defaultHappiness,
      'defaultEnergy': instance.defaultEnergy,
      'maxProgressHours': instance.maxProgressHours,
    };

_RewardsConfig _$RewardsConfigFromJson(Map<String, dynamic> json) =>
    _RewardsConfig(
      minigameBase: (json['minigameBase'] as num?)?.toInt() ?? 10,
      rewardedAdBase: (json['rewardedAdBase'] as num?)?.toInt() ?? 25,
    );

Map<String, dynamic> _$RewardsConfigToJson(_RewardsConfig instance) =>
    <String, dynamic>{
      'minigameBase': instance.minigameBase,
      'rewardedAdBase': instance.rewardedAdBase,
    };

_ShopConfig _$ShopConfigFromJson(Map<String, dynamic> json) => _ShopConfig(
  accessoryPrices:
      (json['accessoryPrices'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
);

Map<String, dynamic> _$ShopConfigToJson(_ShopConfig instance) =>
    <String, dynamic>{'accessoryPrices': instance.accessoryPrices};
