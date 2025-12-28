import "package:freezed_annotation/freezed_annotation.dart";

part "game_config_dto.freezed.dart";
part "game_config_dto.g.dart";

/// DTO for GameConfig (matches domain structure for JSON serialization).
@freezed
abstract class GameConfigDto with _$GameConfigDto {
  const factory GameConfigDto({
    required DecayConfigDto decay,
    required ThresholdsConfigDto thresholds,
    required LimitsConfigDto limits,
    required RewardsConfigDto rewards,
    required ShopConfigDto shop,
    required ActionsConfigDto actions,
  }) = _GameConfigDto;

  factory GameConfigDto.fromJson(Map<String, dynamic> json) => _$GameConfigDtoFromJson(json);

  /// Default configuration DTO (matches GameConfig.defaults()).
  /// Used in migration when configSnapshot is missing from old saves.
  factory GameConfigDto.defaults() => const GameConfigDto(
    decay: DecayConfigDto(hungerPerHour: 5.0, dirtinessPerHour: 3.0, boredomPerHour: 4.0),
    thresholds: ThresholdsConfigDto(
      isHungry: 60,
      isDirty: 60,
      isBored: 60,
      dirtinessRenderStart: 35,
      hungerRenderStart: 55,
      boredomRenderStart: 60,
    ),
    limits: LimitsConfigDto(min: 0, max: 100, maxProgressHours: 24),
    rewards: RewardsConfigDto(
      minigameBase: 10,
      rewardedAdBase: 25,
      minigame: MinigameRewardsConfigDto(baseSoft: 10, softPerScore: 1, maxSoft: 200),
    ),
    shop: ShopConfigDto(
      items: [
        ShopItemDto(id: "bow.cute", title: "Cute Bow", priceSoft: 50, slot: "head", accessoryKey: "bow.cute"),
        ShopItemDto(id: "glasses.round", title: "Round Glasses", priceSoft: 75, slot: "face", accessoryKey: "glasses.round"),
        ShopItemDto(id: "paws.wristbands", title: "Wristbands", priceSoft: 30, slot: "paws", accessoryKey: "paws.wristbands"),
        ShopItemDto(id: "bow.elegant", title: "Elegant Bow", priceSoft: 80, slot: "head", accessoryKey: "bow.elegant"),
        ShopItemDto(id: "glasses.sunglasses", title: "Sunglasses", priceSoft: 100, slot: "face", accessoryKey: "glasses.sunglasses"),
        ShopItemDto(id: "paws.anklets", title: "Anklets", priceSoft: 40, slot: "paws", accessoryKey: "paws.anklets"),
        ShopItemDto(id: "back.cape", title: "Cape", priceSoft: 120, slot: "back", accessoryKey: "back.cape"),
        ShopItemDto(id: "hand.ring", title: "Ring", priceSoft: 60, slot: "hand", accessoryKey: "hand.ring"),
      ],
    ),
    actions: ActionsConfigDto(
      feed: ActionConfigDto(deltaHunger: -25, deltaDirtiness: 2, deltaBoredom: 0),
      clean: ActionConfigDto(deltaHunger: 0, deltaDirtiness: -30, deltaBoredom: 0),
      play: ActionConfigDto(deltaHunger: 3, deltaDirtiness: 1, deltaBoredom: -25),
    ),
  );
}

@freezed
abstract class DecayConfigDto with _$DecayConfigDto {
  const factory DecayConfigDto({
    @Default(5.0) double hungerPerHour,
    @Default(3.0) double dirtinessPerHour,
    @Default(4.0) double boredomPerHour,
  }) = _DecayConfigDto;

  factory DecayConfigDto.fromJson(Map<String, dynamic> json) => _$DecayConfigDtoFromJson(json);
}

@freezed
abstract class ThresholdsConfigDto with _$ThresholdsConfigDto {
  const factory ThresholdsConfigDto({
    @Default(60) int isHungry,
    @Default(60) int isDirty,
    @Default(60) int isBored,
    @Default(35) int dirtinessRenderStart,
    @Default(55) int hungerRenderStart,
    @Default(60) int boredomRenderStart,
  }) = _ThresholdsConfigDto;

  factory ThresholdsConfigDto.fromJson(Map<String, dynamic> json) =>
      _$ThresholdsConfigDtoFromJson(json);
}

@freezed
abstract class LimitsConfigDto with _$LimitsConfigDto {
  const factory LimitsConfigDto({
    @Default(0) int min,
    @Default(100) int max,
    @Default(24) int maxProgressHours,
  }) = _LimitsConfigDto;

  factory LimitsConfigDto.fromJson(Map<String, dynamic> json) => _$LimitsConfigDtoFromJson(json);
}

@freezed
abstract class MinigameRewardsConfigDto with _$MinigameRewardsConfigDto {
  const factory MinigameRewardsConfigDto({
    @Default(10) int baseSoft,
    @Default(1) int softPerScore,
    @Default(200) int maxSoft,
  }) = _MinigameRewardsConfigDto;

  factory MinigameRewardsConfigDto.fromJson(Map<String, dynamic> json) =>
      _$MinigameRewardsConfigDtoFromJson(json);
}

@freezed
abstract class RewardsConfigDto with _$RewardsConfigDto {
  const factory RewardsConfigDto({
    @Default(10) int minigameBase,
    @Default(25) int rewardedAdBase,
    @Default(MinigameRewardsConfigDto()) MinigameRewardsConfigDto minigame,
  }) = _RewardsConfigDto;

  factory RewardsConfigDto.fromJson(Map<String, dynamic> json) => _$RewardsConfigDtoFromJson(json);
}

@freezed
abstract class ShopItemDto with _$ShopItemDto {
  const factory ShopItemDto({
    required String id,
    required String title,
    required int priceSoft,
    required String slot,
    required String accessoryKey,
  }) = _ShopItemDto;

  factory ShopItemDto.fromJson(Map<String, dynamic> json) => _$ShopItemDtoFromJson(json);
}

@freezed
abstract class ShopConfigDto with _$ShopConfigDto {
  const factory ShopConfigDto({
    @Default([]) List<ShopItemDto> items,
  }) = _ShopConfigDto;

  factory ShopConfigDto.fromJson(Map<String, dynamic> json) => _$ShopConfigDtoFromJson(json);
}

@freezed
abstract class ActionConfigDto with _$ActionConfigDto {
  const factory ActionConfigDto({
    @Default(0) int deltaHunger,
    @Default(0) int deltaDirtiness,
    @Default(0) int deltaBoredom,
  }) = _ActionConfigDto;

  factory ActionConfigDto.fromJson(Map<String, dynamic> json) => _$ActionConfigDtoFromJson(json);
}

@freezed
abstract class ActionsConfigDto with _$ActionsConfigDto {
  const factory ActionsConfigDto({
    required ActionConfigDto feed,
    required ActionConfigDto clean,
    required ActionConfigDto play,
  }) = _ActionsConfigDto;

  factory ActionsConfigDto.fromJson(Map<String, dynamic> json) => _$ActionsConfigDtoFromJson(json);
}
