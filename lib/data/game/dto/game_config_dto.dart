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
  }) = _GameConfigDto;

  factory GameConfigDto.fromJson(Map<String, dynamic> json) => _$GameConfigDtoFromJson(json);

  /// Default configuration DTO (matches GameConfig.defaults()).
  /// Used in migration when configSnapshot is missing from old saves.
  factory GameConfigDto.defaults() => const GameConfigDto(
    decay: DecayConfigDto(
      hungerPerHour: 5.0,
      dirtinessPerHour: 3.0,
      sleepinessPerHour: 4.0,
      happinessPerHour: 2.0,
      energyPerHour: 3.0,
    ),
    thresholds: ThresholdsConfigDto(
      isHungry: 60,
      isDirty: 60,
      isSleepy: 60,
      dirtinessRenderStart: 35,
      hungerRenderStart: 55,
      sleepinessRenderStart: 60,
    ),
    limits: LimitsConfigDto(
      min: 0,
      max: 100,
      defaultHappiness: 80,
      defaultEnergy: 80,
      maxProgressHours: 24,
    ),
    rewards: RewardsConfigDto(minigameBase: 10, rewardedAdBase: 25),
    shop: ShopConfigDto(accessoryPrices: {"bow": 50, "glasses": 75, "wristbands": 30}),
  );
}

@freezed
abstract class DecayConfigDto with _$DecayConfigDto {
  const factory DecayConfigDto({
    @Default(5.0) double hungerPerHour,
    @Default(3.0) double dirtinessPerHour,
    @Default(4.0) double sleepinessPerHour,
    @Default(2.0) double happinessPerHour,
    @Default(3.0) double energyPerHour,
  }) = _DecayConfigDto;

  factory DecayConfigDto.fromJson(Map<String, dynamic> json) => _$DecayConfigDtoFromJson(json);
}

@freezed
abstract class ThresholdsConfigDto with _$ThresholdsConfigDto {
  const factory ThresholdsConfigDto({
    @Default(60) int isHungry,
    @Default(60) int isDirty,
    @Default(60) int isSleepy,
    @Default(35) int dirtinessRenderStart,
    @Default(55) int hungerRenderStart,
    @Default(60) int sleepinessRenderStart,
  }) = _ThresholdsConfigDto;

  factory ThresholdsConfigDto.fromJson(Map<String, dynamic> json) =>
      _$ThresholdsConfigDtoFromJson(json);
}

@freezed
abstract class LimitsConfigDto with _$LimitsConfigDto {
  const factory LimitsConfigDto({
    @Default(0) int min,
    @Default(100) int max,
    @Default(80) int defaultHappiness,
    @Default(80) int defaultEnergy,
    @Default(24) int maxProgressHours,
  }) = _LimitsConfigDto;

  factory LimitsConfigDto.fromJson(Map<String, dynamic> json) => _$LimitsConfigDtoFromJson(json);
}

@freezed
abstract class RewardsConfigDto with _$RewardsConfigDto {
  const factory RewardsConfigDto({@Default(10) int minigameBase, @Default(25) int rewardedAdBase}) =
      _RewardsConfigDto;

  factory RewardsConfigDto.fromJson(Map<String, dynamic> json) => _$RewardsConfigDtoFromJson(json);
}

@freezed
abstract class ShopConfigDto with _$ShopConfigDto {
  const factory ShopConfigDto({@Default({}) Map<String, int> accessoryPrices}) = _ShopConfigDto;

  factory ShopConfigDto.fromJson(Map<String, dynamic> json) => _$ShopConfigDtoFromJson(json);
}
