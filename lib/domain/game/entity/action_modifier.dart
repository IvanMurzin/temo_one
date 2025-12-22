import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/domain/game/entity/game_state.dart";

/// Modifier interface for future-proof extension of action effects.
/// Modifiers can be applied to base effects (e.g., items, buffs).
/// Each modifier receives the base effect and returns an updated effect.
abstract class ActionModifier {
  /// Modifies the base action effect.
  /// [state] - current game state
  /// [type] - type of care action being applied
  /// [base] - base effect from config
  /// Returns modified effect.
  ActionEffect modify({
    required GameState state,
    required CareActionType type,
    required ActionEffect base,
  });
}
