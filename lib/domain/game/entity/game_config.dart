import "package:freezed_annotation/freezed_annotation.dart";

part "game_config.freezed.dart";
part "game_config.g.dart";

/// Game configuration for economy, progression, and tuning.
@freezed
abstract class GameConfig with _$GameConfig {
  const GameConfig._();

  const factory GameConfig({
    required DecayConfig decay,
    required ThresholdsConfig thresholds,
    required LimitsConfig limits,
    required RewardsConfig rewards,
    required ShopConfig shop,
    required ActionsConfig actions,
  }) = _GameConfig;

  factory GameConfig.fromJson(Map<String, dynamic> json) => _$GameConfigFromJson(json);

  /// Default configuration values (matches assets/config/game_config.json).
  /// Used as fallback when config loading fails.
  factory GameConfig.defaults() => const GameConfig(
    decay: DecayConfig(hungerPerHour: 5.0, dirtinessPerHour: 3.0, boredomPerHour: 4.0),
    thresholds: ThresholdsConfig(
      isHungry: 60,
      isDirty: 60,
      isBored: 60,
      dirtinessRenderStart: 35,
      hungerRenderStart: 55,
      boredomRenderStart: 60,
    ),
    limits: LimitsConfig(min: 0, max: 100, maxProgressHours: 24),
    rewards: RewardsConfig(
      minigameBase: 10,
      rewardedAdBase: 25,
      minigame: MinigameRewardsConfig(baseSoft: 10, softPerScore: 1, maxSoft: 200),
    ),
    shop: ShopConfig(
      items: [
        ShopItem(
          id: "bow.cute",
          title: "Cute Bow",
          priceSoft: 50,
          slot: "head",
          accessoryKey: "bow.cute",
        ),
        ShopItem(
          id: "glasses.round",
          title: "Round Glasses",
          priceSoft: 75,
          slot: "face",
          accessoryKey: "glasses.round",
        ),
        ShopItem(
          id: "paws.wristbands",
          title: "Wristbands",
          priceSoft: 30,
          slot: "paws",
          accessoryKey: "paws.wristbands",
        ),
        ShopItem(
          id: "bow.elegant",
          title: "Elegant Bow",
          priceSoft: 80,
          slot: "head",
          accessoryKey: "bow.elegant",
        ),
        ShopItem(
          id: "glasses.sunglasses",
          title: "Sunglasses",
          priceSoft: 100,
          slot: "face",
          accessoryKey: "glasses.sunglasses",
        ),
        ShopItem(
          id: "paws.anklets",
          title: "Anklets",
          priceSoft: 40,
          slot: "paws",
          accessoryKey: "paws.anklets",
        ),
        ShopItem(
          id: "back.cape",
          title: "Cape",
          priceSoft: 120,
          slot: "back",
          accessoryKey: "back.cape",
        ),
        ShopItem(
          id: "hand.ring",
          title: "Ring",
          priceSoft: 60,
          slot: "hand",
          accessoryKey: "hand.ring",
        ),
      ],
    ),
    actions: ActionsConfig(
      feed: ActionConfig(deltaHunger: -25, deltaDirtiness: 2, deltaBoredom: 0),
      clean: ActionConfig(deltaHunger: 0, deltaDirtiness: -30, deltaBoredom: 0),
      play: ActionConfig(deltaHunger: 3, deltaDirtiness: 1, deltaBoredom: -25),
    ),
  );
}

@freezed
abstract class DecayConfig with _$DecayConfig {
  const factory DecayConfig({
    @Default(5.0) double hungerPerHour,
    @Default(3.0) double dirtinessPerHour,
    @Default(4.0) double boredomPerHour,
  }) = _DecayConfig;

  factory DecayConfig.fromJson(Map<String, dynamic> json) => _$DecayConfigFromJson(json);
}

@freezed
abstract class ThresholdsConfig with _$ThresholdsConfig {
  const factory ThresholdsConfig({
    @Default(60) int isHungry,
    @Default(60) int isDirty,
    @Default(60) int isBored,
    @Default(35) int dirtinessRenderStart,
    @Default(55) int hungerRenderStart,
    @Default(60) int boredomRenderStart,
  }) = _ThresholdsConfig;

  factory ThresholdsConfig.fromJson(Map<String, dynamic> json) => _$ThresholdsConfigFromJson(json);
}

@freezed
abstract class LimitsConfig with _$LimitsConfig {
  const factory LimitsConfig({
    @Default(0) int min,
    @Default(100) int max,
    @Default(24) int maxProgressHours, // Maximum hours to apply in one session (anti-cheat)
  }) = _LimitsConfig;

  factory LimitsConfig.fromJson(Map<String, dynamic> json) => _$LimitsConfigFromJson(json);
}

@freezed
abstract class MinigameRewardsConfig with _$MinigameRewardsConfig {
  const factory MinigameRewardsConfig({
    @Default(10) int baseSoft,
    @Default(1) int softPerScore,
    @Default(200) int maxSoft,
  }) = _MinigameRewardsConfig;

  factory MinigameRewardsConfig.fromJson(Map<String, dynamic> json) =>
      _$MinigameRewardsConfigFromJson(json);
}

@freezed
abstract class RewardsConfig with _$RewardsConfig {
  const factory RewardsConfig({
    @Default(10) int minigameBase,
    @Default(25) int rewardedAdBase,
    @Default(MinigameRewardsConfig()) MinigameRewardsConfig minigame,
  }) = _RewardsConfig;

  factory RewardsConfig.fromJson(Map<String, dynamic> json) => _$RewardsConfigFromJson(json);
}

@freezed
abstract class ShopItem with _$ShopItem {
  const factory ShopItem({
    required String id,
    required String title,
    required int priceSoft,
    required String slot,
    required String accessoryKey,
    String? assetPath,
  }) = _ShopItem;

  factory ShopItem.fromJson(Map<String, dynamic> json) => _$ShopItemFromJson(json);
}

@freezed
abstract class ShopConfig with _$ShopConfig {
  const factory ShopConfig({@Default([]) List<ShopItem> items}) = _ShopConfig;

  factory ShopConfig.fromJson(Map<String, dynamic> json) => _$ShopConfigFromJson(json);
}

@freezed
abstract class ActionConfig with _$ActionConfig {
  const factory ActionConfig({
    @Default(0) int deltaHunger,
    @Default(0) int deltaDirtiness,
    @Default(0) int deltaBoredom,
  }) = _ActionConfig;

  factory ActionConfig.fromJson(Map<String, dynamic> json) => _$ActionConfigFromJson(json);
}

@freezed
abstract class ActionsConfig with _$ActionsConfig {
  const factory ActionsConfig({
    required ActionConfig feed,
    required ActionConfig clean,
    required ActionConfig play,
  }) = _ActionsConfig;

  factory ActionsConfig.fromJson(Map<String, dynamic> json) => _$ActionsConfigFromJson(json);
}
