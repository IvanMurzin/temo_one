import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/presentation/game/bloc/pet_feedback_event.dart";

import "pet_reaction.dart";

/// Maps PetFeedbackEvent to PetReaction for animation triggers.
/// Only processes action events; progression events are ignored.
class PetReactionMapper {
  /// Base delta value used for intensity calculation.
  static const double _intensityBase = 25.0;

  /// Minimum intensity to ensure weak reactions are still visible.
  static const double _minIntensity = 0.15;

  /// Maximum intensity.
  static const double _maxIntensity = 1.0;

  /// Maps feedback event to reaction, or returns null if event should be ignored.
  static PetReaction? map({required PetFeedbackEvent event, required int token}) {
    // Only process action events; ignore progression.
    if (event.source != PetFeedbackSource.action || event.actionType == null) {
      return null;
    }

    final primaryDelta = _getPrimaryDelta(event);
    final intensity = (primaryDelta / _intensityBase).clamp(_minIntensity, _maxIntensity);

    return PetReaction(
      token: token,
      kind: _mapActionTypeToKind(event.actionType!),
      intensity: intensity,
    );
  }

  /// Gets the primary delta for the action type (the stat that action affects).
  static int _getPrimaryDelta(PetFeedbackEvent event) {
    switch (event.actionType) {
      case CareActionType.feed:
        return event.hungerDelta.abs();
      case CareActionType.clean:
        return event.dirtinessDelta.abs();
      case CareActionType.play:
        return event.boredomDelta.abs();
      case null:
        return 0;
    }
  }

  /// Maps CareActionType to PetReactionKind.
  static PetReactionKind _mapActionTypeToKind(CareActionType actionType) {
    switch (actionType) {
      case CareActionType.feed:
        return PetReactionKind.feed;
      case CareActionType.clean:
        return PetReactionKind.clean;
      case CareActionType.play:
        return PetReactionKind.play;
    }
  }
}
