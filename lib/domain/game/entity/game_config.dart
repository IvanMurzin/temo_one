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
  }) = _GameConfig;

  factory GameConfig.fromJson(Map<String, dynamic> json) => _$GameConfigFromJson(json);

  /// Default configuration values (matches assets/config/game_config.json).
  /// Used as fallback when config loading fails.
  factory GameConfig.defaults() => const GameConfig(
    decay: DecayConfig(
      hungerPerHour: 5.0,
      dirtinessPerHour: 3.0,
      sleepinessPerHour: 4.0,
      happinessPerHour: 2.0,
      energyPerHour: 3.0,
    ),
    thresholds: ThresholdsConfig(
      isHungry: 60,
      isDirty: 60,
      isSleepy: 60,
      dirtinessRenderStart: 35,
      hungerRenderStart: 55,
      sleepinessRenderStart: 60,
    ),
    limits: LimitsConfig(
      min: 0,
      max: 100,
      defaultHappiness: 80,
      defaultEnergy: 80,
      maxProgressHours: 24,
    ),
    rewards: RewardsConfig(minigameBase: 10, rewardedAdBase: 25),
    shop: ShopConfig(accessoryPrices: {"bow": 50, "glasses": 75, "wristbands": 30}),
  );
}

@freezed
abstract class DecayConfig with _$DecayConfig {
  const factory DecayConfig({
    @Default(5.0) double hungerPerHour,
    @Default(3.0) double dirtinessPerHour,
    @Default(4.0) double sleepinessPerHour,
    @Default(2.0) double happinessPerHour,
    @Default(3.0) double energyPerHour,
  }) = _DecayConfig;

  factory DecayConfig.fromJson(Map<String, dynamic> json) => _$DecayConfigFromJson(json);
}

@freezed
abstract class ThresholdsConfig with _$ThresholdsConfig {
  const factory ThresholdsConfig({
    @Default(60) int isHungry,
    @Default(60) int isDirty,
    @Default(60) int isSleepy,
    @Default(35) int dirtinessRenderStart,
    @Default(55) int hungerRenderStart,
    @Default(60) int sleepinessRenderStart,
  }) = _ThresholdsConfig;

  factory ThresholdsConfig.fromJson(Map<String, dynamic> json) => _$ThresholdsConfigFromJson(json);
}

@freezed
abstract class LimitsConfig with _$LimitsConfig {
  const factory LimitsConfig({
    @Default(0) int min,
    @Default(100) int max,
    @Default(80) int defaultHappiness,
    @Default(80) int defaultEnergy,
    @Default(24) int maxProgressHours, // Maximum hours to apply in one session (anti-cheat)
  }) = _LimitsConfig;

  factory LimitsConfig.fromJson(Map<String, dynamic> json) => _$LimitsConfigFromJson(json);
}

@freezed
abstract class RewardsConfig with _$RewardsConfig {
  const factory RewardsConfig({@Default(10) int minigameBase, @Default(25) int rewardedAdBase}) =
      _RewardsConfig;

  factory RewardsConfig.fromJson(Map<String, dynamic> json) => _$RewardsConfigFromJson(json);
}

@freezed
abstract class ShopConfig with _$ShopConfig {
  const factory ShopConfig({@Default({}) Map<String, int> accessoryPrices}) = _ShopConfig;

  factory ShopConfig.fromJson(Map<String, dynamic> json) => _$ShopConfigFromJson(json);
}
