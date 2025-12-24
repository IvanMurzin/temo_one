import "package:flutter/foundation.dart";

import "package:temo_one/presentation/game/bloc/pet_feedback_event.dart";

import "pet_reaction.dart";
import "pet_reaction_mapper.dart";

/// Controller for pet reaction animations.
/// Manages reaction state and prevents duplicate/overlapping animations.
class PetReactionController extends ValueNotifier<PetReaction?> {
  PetReactionController() : super(null);

  int _token = 0;
  DateTime? _lastActionAt;
  int _lastEventHash = 0;

  /// Cooldown period to prevent progression events from overriding action reactions.
  static const Duration _progressionCooldown = Duration(milliseconds: 750);

  /// Triggers a reaction animation for the given feedback event.
  /// Deduplicates identical events and applies cooldown for progression events.
  void play(PetFeedbackEvent event) {
    final eventHash = _computeEventHash(event);

    // Deduplicate: ignore if same event was already processed.
    if (eventHash == _lastEventHash) {
      return;
    }
    _lastEventHash = eventHash;

    final now = DateTime.now();

    // Apply cooldown: ignore progression events shortly after an action.
    if (event.source == PetFeedbackSource.progression &&
        _lastActionAt != null &&
        now.difference(_lastActionAt!) < _progressionCooldown) {
      return;
    }

    // Track action time for cooldown.
    if (event.source == PetFeedbackSource.action) {
      _lastActionAt = now;
    }

    final reaction = PetReactionMapper.map(event: event, token: _token);
    if (reaction == null) {
      return;
    }

    _token++;
    value = reaction;
  }

  /// Computes hash of event to detect duplicates.
  int _computeEventHash(PetFeedbackEvent event) {
    return Object.hash(
      event.source,
      event.actionType,
      event.hungerDelta,
      event.dirtinessDelta,
      event.boredomDelta,
      event.hungryBecameTrue,
      event.dirtyBecameTrue,
      event.boredBecameTrue,
      event.hungerHitMin,
      event.dirtinessHitMin,
      event.boredomHitMin,
      event.hungerHitMax,
      event.dirtinessHitMax,
      event.boredomHitMax,
    );
  }
}
