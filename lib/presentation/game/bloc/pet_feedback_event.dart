import "package:freezed_annotation/freezed_annotation.dart";
import "package:temo_one/domain/game/entity/care_action.dart";

part "pet_feedback_event.freezed.dart";

/// Source of pet feedback event.
enum PetFeedbackSource { action, progression }

/// Presentation-only event that triggers "liveness" animations.
/// Emitted whenever pet stats (hunger/dirtiness/boredom) change.
@freezed
abstract class PetFeedbackEvent with _$PetFeedbackEvent {
  const factory PetFeedbackEvent({
    required String id,
    required DateTime nowUtc,
    required PetFeedbackSource source,
    CareActionType? actionType,
    required int hungerDelta,
    required int dirtinessDelta,
    required int boredomDelta,
    required bool hungerHitMin,
    required bool hungerHitMax,
    required bool dirtinessHitMin,
    required bool dirtinessHitMax,
    required bool boredomHitMin,
    required bool boredomHitMax,
    required bool hungryBecameTrue,
    required bool hungryBecameFalse,
    required bool dirtyBecameTrue,
    required bool dirtyBecameFalse,
    required bool boredBecameTrue,
    required bool boredBecameFalse,
  }) = _PetFeedbackEvent;
}
