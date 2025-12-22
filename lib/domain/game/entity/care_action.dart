import "package:freezed_annotation/freezed_annotation.dart";
import "package:temo_one/domain/game/entity/game_state.dart";

part "care_action.freezed.dart";

/// Type of care action that can be applied to the pet.
enum CareActionType { feed, clean, play }

/// Effect of a care action on pet stats (deltas).
@freezed
abstract class ActionEffect with _$ActionEffect {
  const factory ActionEffect({
    required int hungerDelta,
    required int dirtinessDelta,
    required int boredomDelta,
  }) = _ActionEffect;
}

/// Result of applying a care action.
@freezed
abstract class ActionApplyResult with _$ActionApplyResult {
  const factory ActionApplyResult({
    required GameState next,
    required ActionEffect applied,
    String? noOpReason,
  }) = _ActionApplyResult;
}
