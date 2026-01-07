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
  actions: ActionsConfig.fromJson(json['actions'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GameConfigToJson(_GameConfig instance) =>
    <String, dynamic>{
      'decay': instance.decay,
      'thresholds': instance.thresholds,
      'limits': instance.limits,
      'rewards': instance.rewards,
      'shop': instance.shop,
      'actions': instance.actions,
    };

_DecayConfig _$DecayConfigFromJson(Map<String, dynamic> json) => _DecayConfig(
  hungerPerHour: (json['hungerPerHour'] as num?)?.toDouble() ?? 5.0,
  dirtinessPerHour: (json['dirtinessPerHour'] as num?)?.toDouble() ?? 3.0,
  boredomPerHour: (json['boredomPerHour'] as num?)?.toDouble() ?? 4.0,
);

Map<String, dynamic> _$DecayConfigToJson(_DecayConfig instance) =>
    <String, dynamic>{
      'hungerPerHour': instance.hungerPerHour,
      'dirtinessPerHour': instance.dirtinessPerHour,
      'boredomPerHour': instance.boredomPerHour,
    };

_ThresholdsConfig _$ThresholdsConfigFromJson(Map<String, dynamic> json) =>
    _ThresholdsConfig(
      isHungry: (json['isHungry'] as num?)?.toInt() ?? 60,
      isDirty: (json['isDirty'] as num?)?.toInt() ?? 60,
      isBored: (json['isBored'] as num?)?.toInt() ?? 60,
      dirtinessRenderStart:
          (json['dirtinessRenderStart'] as num?)?.toInt() ?? 35,
      hungerRenderStart: (json['hungerRenderStart'] as num?)?.toInt() ?? 55,
      boredomRenderStart: (json['boredomRenderStart'] as num?)?.toInt() ?? 60,
    );

Map<String, dynamic> _$ThresholdsConfigToJson(_ThresholdsConfig instance) =>
    <String, dynamic>{
      'isHungry': instance.isHungry,
      'isDirty': instance.isDirty,
      'isBored': instance.isBored,
      'dirtinessRenderStart': instance.dirtinessRenderStart,
      'hungerRenderStart': instance.hungerRenderStart,
      'boredomRenderStart': instance.boredomRenderStart,
    };

_LimitsConfig _$LimitsConfigFromJson(Map<String, dynamic> json) =>
    _LimitsConfig(
      min: (json['min'] as num?)?.toInt() ?? 0,
      max: (json['max'] as num?)?.toInt() ?? 100,
      maxProgressHours: (json['maxProgressHours'] as num?)?.toInt() ?? 24,
    );

Map<String, dynamic> _$LimitsConfigToJson(_LimitsConfig instance) =>
    <String, dynamic>{
      'min': instance.min,
      'max': instance.max,
      'maxProgressHours': instance.maxProgressHours,
    };

_MinigameRewardsConfig _$MinigameRewardsConfigFromJson(
  Map<String, dynamic> json,
) => _MinigameRewardsConfig(
  baseSoft: (json['baseSoft'] as num?)?.toInt() ?? 10,
  softPerScore: (json['softPerScore'] as num?)?.toInt() ?? 1,
  maxSoft: (json['maxSoft'] as num?)?.toInt() ?? 200,
);

Map<String, dynamic> _$MinigameRewardsConfigToJson(
  _MinigameRewardsConfig instance,
) => <String, dynamic>{
  'baseSoft': instance.baseSoft,
  'softPerScore': instance.softPerScore,
  'maxSoft': instance.maxSoft,
};

_RewardsConfig _$RewardsConfigFromJson(Map<String, dynamic> json) =>
    _RewardsConfig(
      minigameBase: (json['minigameBase'] as num?)?.toInt() ?? 10,
      rewardedAdBase: (json['rewardedAdBase'] as num?)?.toInt() ?? 25,
      minigame: json['minigame'] == null
          ? const MinigameRewardsConfig()
          : MinigameRewardsConfig.fromJson(
              json['minigame'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$RewardsConfigToJson(_RewardsConfig instance) =>
    <String, dynamic>{
      'minigameBase': instance.minigameBase,
      'rewardedAdBase': instance.rewardedAdBase,
      'minigame': instance.minigame,
    };

_ShopItem _$ShopItemFromJson(Map<String, dynamic> json) => _ShopItem(
  id: json['id'] as String,
  title: json['title'] as String,
  priceSoft: (json['priceSoft'] as num).toInt(),
  slot: $enumDecode(_$AccessorySlotEnumMap, json['slot']),
  accessoryKey: json['accessoryKey'] as String,
  assetPath: json['assetPath'] as String?,
);

Map<String, dynamic> _$ShopItemToJson(_ShopItem instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'priceSoft': instance.priceSoft,
  'slot': _$AccessorySlotEnumMap[instance.slot]!,
  'accessoryKey': instance.accessoryKey,
  'assetPath': instance.assetPath,
};

const _$AccessorySlotEnumMap = {
  AccessorySlot.back: 'back',
  AccessorySlot.head: 'head',
  AccessorySlot.face: 'face',
  AccessorySlot.neck: 'neck',
  AccessorySlot.hand: 'hand',
};

_ShopConfig _$ShopConfigFromJson(Map<String, dynamic> json) => _ShopConfig(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ShopItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ShopConfigToJson(_ShopConfig instance) =>
    <String, dynamic>{'items': instance.items};

_ActionConfig _$ActionConfigFromJson(Map<String, dynamic> json) =>
    _ActionConfig(
      deltaHunger: (json['deltaHunger'] as num?)?.toInt() ?? 0,
      deltaDirtiness: (json['deltaDirtiness'] as num?)?.toInt() ?? 0,
      deltaBoredom: (json['deltaBoredom'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ActionConfigToJson(_ActionConfig instance) =>
    <String, dynamic>{
      'deltaHunger': instance.deltaHunger,
      'deltaDirtiness': instance.deltaDirtiness,
      'deltaBoredom': instance.deltaBoredom,
    };

_ActionsConfig _$ActionsConfigFromJson(Map<String, dynamic> json) =>
    _ActionsConfig(
      feed: ActionConfig.fromJson(json['feed'] as Map<String, dynamic>),
      clean: ActionConfig.fromJson(json['clean'] as Map<String, dynamic>),
      play: ActionConfig.fromJson(json['play'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ActionsConfigToJson(_ActionsConfig instance) =>
    <String, dynamic>{
      'feed': instance.feed,
      'clean': instance.clean,
      'play': instance.play,
    };
