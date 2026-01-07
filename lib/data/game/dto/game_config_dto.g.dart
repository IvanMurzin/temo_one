// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_config_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameConfigDto _$GameConfigDtoFromJson(
  Map<String, dynamic> json,
) => _GameConfigDto(
  decay: DecayConfigDto.fromJson(json['decay'] as Map<String, dynamic>),
  thresholds: ThresholdsConfigDto.fromJson(
    json['thresholds'] as Map<String, dynamic>,
  ),
  limits: LimitsConfigDto.fromJson(json['limits'] as Map<String, dynamic>),
  rewards: RewardsConfigDto.fromJson(json['rewards'] as Map<String, dynamic>),
  shop: ShopConfigDto.fromJson(json['shop'] as Map<String, dynamic>),
  actions: ActionsConfigDto.fromJson(json['actions'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GameConfigDtoToJson(_GameConfigDto instance) =>
    <String, dynamic>{
      'decay': instance.decay,
      'thresholds': instance.thresholds,
      'limits': instance.limits,
      'rewards': instance.rewards,
      'shop': instance.shop,
      'actions': instance.actions,
    };

_DecayConfigDto _$DecayConfigDtoFromJson(Map<String, dynamic> json) =>
    _DecayConfigDto(
      hungerPerHour: (json['hungerPerHour'] as num?)?.toDouble() ?? 5.0,
      dirtinessPerHour: (json['dirtinessPerHour'] as num?)?.toDouble() ?? 3.0,
      boredomPerHour: (json['boredomPerHour'] as num?)?.toDouble() ?? 4.0,
    );

Map<String, dynamic> _$DecayConfigDtoToJson(_DecayConfigDto instance) =>
    <String, dynamic>{
      'hungerPerHour': instance.hungerPerHour,
      'dirtinessPerHour': instance.dirtinessPerHour,
      'boredomPerHour': instance.boredomPerHour,
    };

_ThresholdsConfigDto _$ThresholdsConfigDtoFromJson(Map<String, dynamic> json) =>
    _ThresholdsConfigDto(
      isHungry: (json['isHungry'] as num?)?.toInt() ?? 60,
      isDirty: (json['isDirty'] as num?)?.toInt() ?? 60,
      isBored: (json['isBored'] as num?)?.toInt() ?? 60,
      dirtinessRenderStart:
          (json['dirtinessRenderStart'] as num?)?.toInt() ?? 35,
      hungerRenderStart: (json['hungerRenderStart'] as num?)?.toInt() ?? 55,
      boredomRenderStart: (json['boredomRenderStart'] as num?)?.toInt() ?? 60,
    );

Map<String, dynamic> _$ThresholdsConfigDtoToJson(
  _ThresholdsConfigDto instance,
) => <String, dynamic>{
  'isHungry': instance.isHungry,
  'isDirty': instance.isDirty,
  'isBored': instance.isBored,
  'dirtinessRenderStart': instance.dirtinessRenderStart,
  'hungerRenderStart': instance.hungerRenderStart,
  'boredomRenderStart': instance.boredomRenderStart,
};

_LimitsConfigDto _$LimitsConfigDtoFromJson(Map<String, dynamic> json) =>
    _LimitsConfigDto(
      min: (json['min'] as num?)?.toInt() ?? 0,
      max: (json['max'] as num?)?.toInt() ?? 100,
      maxProgressHours: (json['maxProgressHours'] as num?)?.toInt() ?? 24,
    );

Map<String, dynamic> _$LimitsConfigDtoToJson(_LimitsConfigDto instance) =>
    <String, dynamic>{
      'min': instance.min,
      'max': instance.max,
      'maxProgressHours': instance.maxProgressHours,
    };

_MinigameRewardsConfigDto _$MinigameRewardsConfigDtoFromJson(
  Map<String, dynamic> json,
) => _MinigameRewardsConfigDto(
  baseSoft: (json['baseSoft'] as num?)?.toInt() ?? 10,
  softPerScore: (json['softPerScore'] as num?)?.toInt() ?? 1,
  maxSoft: (json['maxSoft'] as num?)?.toInt() ?? 200,
);

Map<String, dynamic> _$MinigameRewardsConfigDtoToJson(
  _MinigameRewardsConfigDto instance,
) => <String, dynamic>{
  'baseSoft': instance.baseSoft,
  'softPerScore': instance.softPerScore,
  'maxSoft': instance.maxSoft,
};

_RewardsConfigDto _$RewardsConfigDtoFromJson(Map<String, dynamic> json) =>
    _RewardsConfigDto(
      minigameBase: (json['minigameBase'] as num?)?.toInt() ?? 10,
      rewardedAdBase: (json['rewardedAdBase'] as num?)?.toInt() ?? 25,
      minigame: json['minigame'] == null
          ? const MinigameRewardsConfigDto()
          : MinigameRewardsConfigDto.fromJson(
              json['minigame'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$RewardsConfigDtoToJson(_RewardsConfigDto instance) =>
    <String, dynamic>{
      'minigameBase': instance.minigameBase,
      'rewardedAdBase': instance.rewardedAdBase,
      'minigame': instance.minigame,
    };

_ShopItemDto _$ShopItemDtoFromJson(Map<String, dynamic> json) => _ShopItemDto(
  id: json['id'] as String,
  title: json['title'] as String,
  priceSoft: (json['priceSoft'] as num).toInt(),
  slot: const AccessorySlotConverter().fromJson(json['slot'] as String),
  accessoryKey: json['accessoryKey'] as String,
  assetPath: json['assetPath'] as String?,
);

Map<String, dynamic> _$ShopItemDtoToJson(_ShopItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'priceSoft': instance.priceSoft,
      'slot': const AccessorySlotConverter().toJson(instance.slot),
      'accessoryKey': instance.accessoryKey,
      'assetPath': instance.assetPath,
    };

_ShopConfigDto _$ShopConfigDtoFromJson(Map<String, dynamic> json) =>
    _ShopConfigDto(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => ShopItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ShopConfigDtoToJson(_ShopConfigDto instance) =>
    <String, dynamic>{'items': instance.items};

_ActionConfigDto _$ActionConfigDtoFromJson(Map<String, dynamic> json) =>
    _ActionConfigDto(
      deltaHunger: (json['deltaHunger'] as num?)?.toInt() ?? 0,
      deltaDirtiness: (json['deltaDirtiness'] as num?)?.toInt() ?? 0,
      deltaBoredom: (json['deltaBoredom'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ActionConfigDtoToJson(_ActionConfigDto instance) =>
    <String, dynamic>{
      'deltaHunger': instance.deltaHunger,
      'deltaDirtiness': instance.deltaDirtiness,
      'deltaBoredom': instance.deltaBoredom,
    };

_ActionsConfigDto _$ActionsConfigDtoFromJson(Map<String, dynamic> json) =>
    _ActionsConfigDto(
      feed: ActionConfigDto.fromJson(json['feed'] as Map<String, dynamic>),
      clean: ActionConfigDto.fromJson(json['clean'] as Map<String, dynamic>),
      play: ActionConfigDto.fromJson(json['play'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ActionsConfigDtoToJson(_ActionsConfigDto instance) =>
    <String, dynamic>{
      'feed': instance.feed,
      'clean': instance.clean,
      'play': instance.play,
    };
