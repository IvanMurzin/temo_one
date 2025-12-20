import "package:injectable/injectable.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";

/// Pure service for determining pet conditions based on states and config thresholds.
/// All thresholds come from GameConfig.thresholds (no hardcoded values).
@injectable
class PetConditionService {
  /// Returns true if pet is hungry (hunger >= config.thresholds.isHungry).
  bool isHungry(PetStates states, GameConfig config) {
    return states.hunger >= config.thresholds.isHungry;
  }

  /// Returns true if pet is dirty (dirtiness >= config.thresholds.isDirty).
  bool isDirty(PetStates states, GameConfig config) {
    return states.dirtiness >= config.thresholds.isDirty;
  }

  /// Returns true if pet is sleepy (sleepiness >= config.thresholds.isSleepy).
  bool isSleepy(PetStates states, GameConfig config) {
    return states.sleepiness >= config.thresholds.isSleepy;
  }

  /// Returns normalized hunger value (0..1) after threshold.
  /// 0 = below threshold, 1 = at max (100).
  double hungerNorm(PetStates states, GameConfig config) {
    final threshold = config.thresholds.hungerRenderStart;
    if (states.hunger < threshold) return 0.0;
    final x = (states.hunger - threshold) / (100 - threshold);
    return x.clamp(0.0, 1.0);
  }

  /// Returns normalized dirtiness value (0..1) after threshold.
  /// 0 = below threshold, 1 = at max (100).
  double dirtinessNorm(PetStates states, GameConfig config) {
    final threshold = config.thresholds.dirtinessRenderStart;
    if (states.dirtiness < threshold) return 0.0;
    final x = (states.dirtiness - threshold) / (100 - threshold);
    return x.clamp(0.0, 1.0);
  }

  /// Returns normalized sleepiness value (0..1) after threshold.
  /// 0 = below threshold, 1 = at max (100).
  double sleepinessNorm(PetStates states, GameConfig config) {
    final threshold = config.thresholds.sleepinessRenderStart;
    if (states.sleepiness < threshold) return 0.0;
    final x = (states.sleepiness - threshold) / (100 - threshold);
    return x.clamp(0.0, 1.0);
  }
}
