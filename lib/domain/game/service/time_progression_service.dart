import "package:injectable/injectable.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/game/entity/game_state.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";

/// Pure service for applying time-based progression to pet states.
/// Deterministic: given (state, config, nowUtc), always produces the same result.
///
/// Safety rules:
/// 1. Time travel (nowUtc < lastSeenUtc): return state unchanged, but always update lastSeenUtc.
/// 2. Maximum progression: clamp hoursPassed to config.limits.maxProgressHours.
/// 3. Config is always provided (non-nullable by design).
@injectable
class TimeProgressionService {
  /// Applies time progression to game state.
  /// Returns updated GameState with progressed pet states and updated lastSeenUtc.
  ///
  /// Rules:
  /// - If nowUtc < lastSeenUtc: return state unchanged (time travel protection), but update lastSeenUtc.
  /// - If delta is zero or negative: return state unchanged, but update lastSeenUtc.
  /// - Clamp hoursPassed to maxProgressHours to prevent huge catch-up spikes.
  /// - Always update lastSeenUtc (even if no progression applied).
  GameState apply(GameState state, GameConfig config, DateTime nowUtc) {
    final delta = nowUtc.difference(state.lastSeenUtc);

    // Rule 1: Time travel protection - do NOT apply progression, but update timestamp
    if (nowUtc.isBefore(state.lastSeenUtc)) {
      // Return state unchanged, but update lastSeenUtc to prevent future time travel
      return state.copyWith(lastSeenUtc: nowUtc);
    }

    // If no time passed, return state as-is (just update timestamp)
    if (delta.isNegative || delta == Duration.zero) {
      return state.copyWith(lastSeenUtc: nowUtc);
    }

    // Compute elapsed hours as DOUBLE with fractional precision
    // Example: 20 minutes = 1200 seconds / 3600.0 = 0.333... hours
    final rawHoursPassed = delta.inSeconds / 3600.0;

    // Rule 2: Clamp to maximum progression hours (anti-cheat protection)
    final maxHours = config.limits.maxProgressHours.toDouble();
    final hoursPassed = rawHoursPassed.clamp(0.0, maxHours);

    // Apply progression to pet states
    final progressedStates = _applyDecay(state.pet.states, config, hoursPassed);

    final updatedPet = state.pet.copyWith(states: progressedStates);

    // Always update lastSeenUtc after progression
    return state.copyWith(pet: updatedPet, lastSeenUtc: nowUtc);
  }

  /// Applies decay/increase to pet states based on config rates and hours passed.
  /// Uses fractional hours for precision (e.g., 20 minutes = 0.333 hours).
  PetStates _applyDecay(PetStates states, GameConfig config, double hoursPassed) {
    final decay = config.decay;
    final limits = config.limits;

    // Hunger, dirtiness, sleepiness: INCREASE with time (0 = good, 100 = bad)
    // Formula: newStat = (oldStat + ratePerHour * hoursPassed).round().clamp(min, max)
    final hungerDelta = decay.hungerPerHour * hoursPassed;
    final newHunger = (states.hunger + hungerDelta).round().clamp(limits.min, limits.max);

    final dirtinessDelta = decay.dirtinessPerHour * hoursPassed;
    final newDirtiness = (states.dirtiness + dirtinessDelta).round().clamp(limits.min, limits.max);

    final sleepinessDelta = decay.sleepinessPerHour * hoursPassed;
    final newSleepiness = (states.sleepiness + sleepinessDelta).round().clamp(
      limits.min,
      limits.max,
    );

    // Happiness, energy: DECREASE with time (0 = bad, 100 = good)
    // Formula: newStat = (oldStat - ratePerHour * hoursPassed).round().clamp(min, max)
    final happinessDelta = decay.happinessPerHour * hoursPassed;
    final newHappiness = (states.happiness - happinessDelta).round().clamp(limits.min, limits.max);

    final energyDelta = decay.energyPerHour * hoursPassed;
    final newEnergy = (states.energy - energyDelta).round().clamp(limits.min, limits.max);

    return states.copyWith(
      hunger: newHunger,
      dirtiness: newDirtiness,
      sleepiness: newSleepiness,
      happiness: newHappiness,
      energy: newEnergy,
    );
  }
}
