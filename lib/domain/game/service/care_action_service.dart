import "package:injectable/injectable.dart";
import "package:temo_one/domain/game/entity/action_modifier.dart";
import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/game/entity/game_state.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";

/// Pure service for applying care actions (feed/clean/play) to pet states.
/// Deterministic: given (state, type, nowUtc, modifiers), always produces the same result.
///
/// Rules:
/// 1. Base effect comes from configSnapshot.actions
/// 2. Modifiers are applied in sequence to modify the base effect
/// 3. Stats are clamped to 0..100 (from config.limits)
/// 4. Applied effect reflects actual deltas after clamping
/// 5. If effect is zero after clamping, noOpReason may be set
@injectable
class CareActionService {
  /// Applies a care action to the game state.
  ///
  /// [state] - current game state
  /// [type] - type of care action (feed/clean/play)
  /// [nowUtc] - current UTC time
  /// [modifiers] - optional list of modifiers to apply to base effect
  ///
  /// Returns ActionApplyResult with:
  /// - next: updated GameState with applied effect
  /// - applied: actual effect applied (after clamping)
  /// - noOpReason: optional reason if no effect was applied
  ActionApplyResult apply(
    GameState state,
    CareActionType type,
    DateTime nowUtc, {
    List<ActionModifier> modifiers = const [],
  }) {
    // Get base effect from config
    final baseEffect = _getBaseEffect(state.configSnapshot, type);

    // Apply modifiers in sequence
    var modifiedEffect = baseEffect;
    for (final modifier in modifiers) {
      modifiedEffect = modifier.modify(state: state, type: type, base: modifiedEffect);
    }

    // Apply effect to pet states with clamping
    final result = _applyEffectToStates(state, modifiedEffect, state.configSnapshot.limits);

    // Check if effect was actually applied (non-zero)
    final isNoOp =
        result.applied.hungerDelta == 0 &&
        result.applied.dirtinessDelta == 0 &&
        result.applied.boredomDelta == 0;

    final noOpReason = isNoOp ? "Already at min/max" : null;

    return ActionApplyResult(
      next: result.nextState,
      applied: result.applied,
      noOpReason: noOpReason,
    );
  }

  /// Gets base effect from config for the given action type.
  ActionEffect _getBaseEffect(GameConfig config, CareActionType type) {
    final actionConfig = switch (type) {
      CareActionType.feed => config.actions.feed,
      CareActionType.clean => config.actions.clean,
      CareActionType.play => config.actions.play,
    };

    return ActionEffect(
      hungerDelta: actionConfig.deltaHunger,
      dirtinessDelta: actionConfig.deltaDirtiness,
      boredomDelta: actionConfig.deltaBoredom,
    );
  }

  /// Applies effect to pet states with clamping and calculates actual applied deltas.
  _ApplyResult _applyEffectToStates(GameState state, ActionEffect effect, LimitsConfig limits) {
    final currentStates = state.pet.states;

    // Calculate new values with clamping
    final newHunger = (currentStates.hunger + effect.hungerDelta).clamp(limits.min, limits.max);
    final newDirtiness = (currentStates.dirtiness + effect.dirtinessDelta).clamp(
      limits.min,
      limits.max,
    );
    final newBoredom = (currentStates.boredom + effect.boredomDelta).clamp(limits.min, limits.max);

    // Calculate actual applied deltas (after clamping)
    final appliedHungerDelta = newHunger - currentStates.hunger;
    final appliedDirtinessDelta = newDirtiness - currentStates.dirtiness;
    final appliedBoredomDelta = newBoredom - currentStates.boredom;

    final appliedEffect = ActionEffect(
      hungerDelta: appliedHungerDelta,
      dirtinessDelta: appliedDirtinessDelta,
      boredomDelta: appliedBoredomDelta,
    );

    final updatedStates = PetStates(
      hunger: newHunger,
      dirtiness: newDirtiness,
      boredom: newBoredom,
      isSick: currentStates.isSick,
    );

    final updatedPet = state.pet.copyWith(states: updatedStates);
    final nextState = state.copyWith(pet: updatedPet);

    return _ApplyResult(nextState: nextState, applied: appliedEffect);
  }
}

/// Internal result for _applyEffectToStates.
class _ApplyResult {
  final GameState nextState;
  final ActionEffect applied;

  _ApplyResult({required this.nextState, required this.applied});
}
