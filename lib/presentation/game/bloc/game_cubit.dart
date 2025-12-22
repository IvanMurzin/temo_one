import "package:flutter_bloc/flutter_bloc.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/core/time/clock.dart";
import "package:temo_one/core/utils/logger.dart";
import "package:temo_one/core/utils/result.dart";
import "package:temo_one/core/utils/usecase.dart";
import "package:temo_one/domain/config/repository/config_repository.dart";
import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/game/entity/game_state.dart" as domain;
import "package:temo_one/domain/game/entity/inventory.dart";
import "package:temo_one/domain/game/entity/wallet.dart";
import "package:temo_one/domain/game/repository/game_repository.dart";
import "package:temo_one/domain/game/service/care_action_service.dart";
import "package:temo_one/domain/game/service/time_progression_service.dart";
import "package:temo_one/domain/pet/entity/pet.dart";
import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "package:temo_one/domain/pet/service/pet_dna_generator.dart";
import "package:temo_one/domain/pet/service/pet_seed_generator.dart";
import "package:temo_one/domain/pet/usecase/apply_cosmetic_usecase.dart";
import "package:temo_one/domain/pet/usecase/ensure_pet_exists_usecase.dart";
import "package:temo_one/domain/pet/usecase/set_pet_states_usecase.dart";
import "package:temo_one/domain/pet/value_object/pet_id.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/game/model/action_report.dart";
import "package:temo_one/presentation/game/model/progression_report.dart";

@injectable
class GameCubit extends Cubit<GameCubitState> {
  final GameRepository _repo;
  final ConfigRepository _configRepo;
  final TimeProgressionService _timeProgression;
  final CareActionService _careAction;
  final EnsurePetExistsUseCase _ensurePetExists;
  final PetSeedGenerator _seedGen;
  final PetDnaGenerator _dnaGen;
  final Clock _clock;
  final ApplyCosmeticUseCase _applyCosmetic;
  final SetPetStatesUseCase _setPetStates;

  bool _hasLoadedOnce = false;
  bool _isMutating = false;

  /// Whether a mutation (care action, time progression, etc.) is currently in progress.
  /// Used by UI to disable buttons during mutations.
  bool get isMutating => _isMutating;

  GameCubit(
    this._repo,
    this._configRepo,
    this._timeProgression,
    this._careAction,
    this._ensurePetExists,
    this._seedGen,
    this._dnaGen,
    this._clock,
    this._applyCosmetic,
    this._setPetStates,
  ) : super(const GameCubitState.initial());

  /// Generates a ProgressionReport for time progression diagnostics.
  /// This mirrors the logic in TimeProgressionService to capture what was computed.
  ProgressionReport _generateProgressionReport(
    domain.GameState stateBefore,
    GameConfig config,
    DateTime nowUtc,
  ) {
    final lastSeenUtcBefore = stateBefore.lastSeenUtc;
    final rawDelta = nowUtc.difference(lastSeenUtcBefore);
    final timeAnomalyDetected = nowUtc.isBefore(lastSeenUtcBefore);
    final maxDeltaHours = config.limits.maxProgressHours.toDouble();

    Duration appliedDelta;
    bool wasClamped;

    if (timeAnomalyDetected || rawDelta.isNegative || rawDelta == Duration.zero) {
      // Time travel or zero delta: no progression applied
      appliedDelta = Duration.zero;
      wasClamped = false;
    } else {
      final rawHoursPassed = rawDelta.inSeconds / 3600.0;
      final maxHours = maxDeltaHours;
      final hoursPassed = rawHoursPassed.clamp(0.0, maxHours);
      wasClamped = rawHoursPassed > maxHours;
      appliedDelta = Duration(seconds: (hoursPassed * 3600).round());
    }

    return ProgressionReport(
      lastSeenUtcBefore: lastSeenUtcBefore,
      nowUtc: nowUtc,
      rawDelta: rawDelta,
      appliedDelta: appliedDelta,
      wasClamped: wasClamped,
      timeAnomalyDetected: timeAnomalyDetected,
      maxDeltaHours: maxDeltaHours,
    );
  }

  Future<void> load() async {
    emit(const GameCubitState.loading());

    // Load config first (always returns valid config, uses defaults on error)
    final configRes = await _configRepo.load();
    final config = configRes.when(
      ok: (c) => c,
      err: (_) => GameConfig.defaults(), // Fallback (should not happen due to ConfigRepositoryImpl)
    );

    final existingRes = await _repo.read();

    existingRes.when(
      ok: (gameStateOrNull) async {
        if (gameStateOrNull != null) {
          // Apply time progression (config is always present in GameState)
          final nowUtc = _clock.now().toUtc();
          // Update config snapshot to latest loaded config
          final withConfig = gameStateOrNull.copyWith(configSnapshot: config);

          // Debug: log BEFORE state in load()
          final before = withConfig.pet.states;
          final delta = nowUtc.difference(withConfig.lastSeenUtc);
          final rawHoursPassed = delta.inSeconds / 3600.0;
          final hoursPassedApplied = rawHoursPassed.clamp(
            0.0,
            config.limits.maxProgressHours.toDouble(),
          );

          logger.d(
            "load() applyTimeProgression BEFORE:\n"
            "  lastSeenUtc: ${withConfig.lastSeenUtc}\n"
            "  nowUtc: $nowUtc\n"
            "  rawDelta: ${delta.inHours}h ${delta.inMinutes % 60}m\n"
            "  rawHoursPassed: $rawHoursPassed\n"
            "  hoursPassedApplied: $hoursPassedApplied\n"
            "  decay rates: hunger=${config.decay.hungerPerHour}, dirtiness=${config.decay.dirtinessPerHour}, boredom=${config.decay.boredomPerHour}\n"
            "  states: hunger=${before.hunger}, dirtiness=${before.dirtiness}, boredom=${before.boredom}",
          );

          // Generate progression report before applying
          final report = _generateProgressionReport(withConfig, config, nowUtc);

          final progressed = _timeProgression.apply(withConfig, config, nowUtc);

          // Debug: log AFTER state in load()
          final after = progressed.pet.states;
          logger.d(
            "load() applyTimeProgression AFTER:\n"
            "  lastSeenUtc: ${progressed.lastSeenUtc}\n"
            "  states: hunger=${after.hunger}, dirtiness=${after.dirtiness}, boredom=${after.boredom}",
          );

          // Persist the progressed state
          final saved = await _repo.write(progressed);
          saved.when(
            ok: (_) {
              _hasLoadedOnce = true;
              // Ensure we emit the UPDATED GameState (with progressed pet.states)
              logger.d(
                "load() EMIT: emitting progressed GameState with hunger=${progressed.pet.states.hunger}, dirtiness=${progressed.pet.states.dirtiness}, boredom=${progressed.pet.states.boredom}",
              );
              emit(
                GameCubitState.ready(
                  gameState: progressed,
                  lastProgressionReport: report,
                  lastActionReport: null,
                ),
              );
            },
            err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
          );
          return;
        }

        // No save exists: ensure pet exists and create initial GameState
        final petRes = await _ensurePetExists(const NoParams());
        petRes.when(
          ok: (pet) async {
            final nowUtc = _clock.now().toUtc();
            final gameState = domain.GameState(
              pet: pet,
              wallet: const Wallet(),
              inventory: const Inventory(),
              configSnapshot: config,
              lastSeenUtc: nowUtc,
            );

            // Generate report with zero delta for new saves
            final report = ProgressionReport(
              lastSeenUtcBefore: nowUtc,
              nowUtc: nowUtc,
              rawDelta: Duration.zero,
              appliedDelta: Duration.zero,
              wasClamped: false,
              timeAnomalyDetected: false,
              maxDeltaHours: config.limits.maxProgressHours.toDouble(),
            );

            final saved = await _repo.write(gameState);
            saved.when(
              ok: (_) {
                _hasLoadedOnce = true;
                emit(
                  GameCubitState.ready(
                    gameState: gameState,
                    lastProgressionReport: report,
                    lastActionReport: null,
                  ),
                );
              },
              err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
            );
          },
          err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
        );
      },
      err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
    );
  }

  /// Regenerates pet for debug purposes.
  /// Creates a new pet and updates GameState, persisting through GameRepository.
  /// This ensures single source of truth (no PetRepository writes).
  Future<void> regenerateForDebug() async {
    final currentGameState = state.maybeWhen(
      ready: (gameState, _, __) => gameState,
      orElse: () => null,
    );
    if (currentGameState == null) return;

    emit(const GameCubitState.loading());

    // Generate new pet (reusing logic from RegeneratePetForDebugUseCase)
    final nowUtc = _clock.now().toUtc();
    final id = const PetId.primary();
    final seed = _seedGen.generate().normalized();
    final dna = _dnaGen.generate(seed: seed, dnaVersion: 1);

    final newPet = Pet(id: id, seed: seed, dna: dna, createdAt: nowUtc, lastSeenAt: nowUtc);

    // Update GameState and persist through GameRepository (single source of truth)
    final updatedGameState = currentGameState.copyWith(pet: newPet, lastSeenUtc: nowUtc);

    final saved = await _repo.write(updatedGameState);
    saved.when(
      ok: (_) {
        // Preserve existing reports or create zero-delta report for regenerated pet
        final existingProgressionReport = state.maybeWhen(
          ready: (_, report, __) => report,
          orElse: () => null,
        );
        final existingActionReport = state.maybeWhen(
          ready: (_, __, actionReport) => actionReport,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: updatedGameState,
            lastProgressionReport: existingProgressionReport,
            lastActionReport: existingActionReport,
          ),
        );
      },
      err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
    );
  }

  Future<void> applyTimeProgression() async {
    final currentGameState = state.maybeWhen(
      ready: (gameState, _, __) => gameState,
      orElse: () => null,
    );
    if (currentGameState == null) return;

    final nowUtc = _clock.now().toUtc();
    // configSnapshot is always present (required in GameState)
    final config = currentGameState.configSnapshot;

    // Debug: log BEFORE state
    final before = currentGameState.pet.states;
    final delta = nowUtc.difference(currentGameState.lastSeenUtc);
    final rawHoursPassed = delta.inSeconds / 3600.0;
    final hoursPassedApplied = rawHoursPassed.clamp(0.0, config.limits.maxProgressHours.toDouble());

    logger.d(
      "applyTimeProgression BEFORE:\n"
      "  lastSeenUtc: ${currentGameState.lastSeenUtc}\n"
      "  nowUtc: $nowUtc\n"
      "  rawDelta: ${delta.inHours}h ${delta.inMinutes % 60}m\n"
      "  rawHoursPassed: $rawHoursPassed\n"
      "  hoursPassedApplied: $hoursPassedApplied\n"
      "  decay rates: hunger=${config.decay.hungerPerHour}, dirtiness=${config.decay.dirtinessPerHour}, boredom=${config.decay.boredomPerHour}\n"
      "  states: hunger=${before.hunger}, dirtiness=${before.dirtiness}, boredom=${before.boredom}",
    );

    // Generate progression report before applying
    final report = _generateProgressionReport(currentGameState, config, nowUtc);

    final progressed = _timeProgression.apply(currentGameState, config, nowUtc);

    // Debug: log AFTER state
    final after = progressed.pet.states;
    logger.d(
      "applyTimeProgression AFTER:\n"
      "  lastSeenUtc: ${progressed.lastSeenUtc}\n"
      "  states: hunger=${after.hunger}, dirtiness=${after.dirtiness}, boredom=${after.boredom}",
    );

    final saved = await _repo.write(progressed);
    saved.when(
      ok: (_) {
        // Ensure we emit the UPDATED GameState (with progressed pet.states)
        // Do NOT emit a state where only ProgressionReport changes
        logger.d(
          "applyTimeProgression EMIT: emitting progressed GameState with hunger=${progressed.pet.states.hunger}, dirtiness=${progressed.pet.states.dirtiness}, boredom=${progressed.pet.states.boredom}",
        );
        final existingActionReport = state.maybeWhen(
          ready: (_, __, actionReport) => actionReport,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: progressed,
            lastProgressionReport: report,
            lastActionReport: existingActionReport,
          ),
        );
      },
      err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
    );
  }

  /// Applies time progression on app resume/foreground.
  /// Debounced to avoid double-applies on quick transitions.
  /// Guarded to prevent double-apply during cold start (waits for initial load to complete).
  Future<void> onAppResumed() async {
    // Guard: do not apply progression until initial load is complete
    if (!_hasLoadedOnce) return;

    final currentGameState = state.maybeWhen(
      ready: (gameState, _, __) => gameState,
      orElse: () => null,
    );
    if (currentGameState == null) return;

    // Apply progression (same logic as applyTimeProgression)
    await applyTimeProgression();
  }

  /// Applies a care action (feed/clean/play) to the pet.
  /// Always syncs time progression first, then applies the action.
  /// Protected by mutation guard to prevent race conditions with tick/resume.
  Future<void> performCareAction(CareActionType type) async {
    // Guard: prevent concurrent mutations
    if (_isMutating) {
      logger.d("performCareAction: skipped (mutation already in progress)");
      return;
    }

    final currentGameState = state.maybeWhen(
      ready: (gameState, _, __) => gameState,
      orElse: () => null,
    );
    if (currentGameState == null) return;

    _isMutating = true;
    try {
      final nowUtc = _clock.now().toUtc();
      final config = currentGameState.configSnapshot;

      // Step 1: Sync time progression first (same logic as applyTimeProgression)
      logger.d(
        "performCareAction($type) BEFORE sync:\n"
        "  lastSeenUtc: ${currentGameState.lastSeenUtc}\n"
        "  nowUtc: $nowUtc\n"
        "  states: hunger=${currentGameState.pet.states.hunger}, dirtiness=${currentGameState.pet.states.dirtiness}, boredom=${currentGameState.pet.states.boredom}",
      );

      final synced = _timeProgression.apply(currentGameState, config, nowUtc);

      logger.d(
        "performCareAction($type) AFTER sync:\n"
        "  lastSeenUtc: ${synced.lastSeenUtc}\n"
        "  states: hunger=${synced.pet.states.hunger}, dirtiness=${synced.pet.states.dirtiness}, boredom=${synced.pet.states.boredom}",
      );

      // Step 2: Apply care action
      final beforeAction = synced.pet.states;
      final baseEffect = _getBaseEffectForReport(config, type);
      final actionResult = _careAction.apply(synced, type, nowUtc);

      logger.d(
        "performCareAction($type) AFTER action:\n"
        "  baseEffect: hunger=${baseEffect.hungerDelta}, dirtiness=${baseEffect.dirtinessDelta}, boredom=${baseEffect.boredomDelta}\n"
        "  appliedEffect: hunger=${actionResult.applied.hungerDelta}, dirtiness=${actionResult.applied.dirtinessDelta}, boredom=${actionResult.applied.boredomDelta}\n"
        "  noOpReason: ${actionResult.noOpReason}\n"
        "  states: hunger=${actionResult.next.pet.states.hunger}, dirtiness=${actionResult.next.pet.states.dirtiness}, boredom=${actionResult.next.pet.states.boredom}",
      );

      // Step 3: Generate ActionReport
      final actionReport = ActionReport(
        actionType: type,
        nowUtc: nowUtc,
        beforeHunger: beforeAction.hunger,
        beforeDirtiness: beforeAction.dirtiness,
        beforeBoredom: beforeAction.boredom,
        baseEffect: baseEffect,
        appliedEffect: actionResult.applied,
        noOpReason: actionResult.noOpReason,
        commitPerformed: true,
      );

      // Step 4: Persist and emit
      final saved = await _repo.write(actionResult.next);
      saved.when(
        ok: (_) {
          final existingProgressionReport = state.maybeWhen(
            ready: (_, report, __) => report,
            orElse: () => null,
          );
          logger.d(
            "performCareAction($type) EMIT: emitting updated GameState with hunger=${actionResult.next.pet.states.hunger}, dirtiness=${actionResult.next.pet.states.dirtiness}, boredom=${actionResult.next.pet.states.boredom}",
          );
          emit(
            GameCubitState.ready(
              gameState: actionResult.next,
              lastProgressionReport: existingProgressionReport,
              lastActionReport: actionReport,
            ),
          );
        },
        err: (f) {
          logger.e("performCareAction($type): failed to save - ${f.debugLabel}");
          emit(GameCubitState.error(message: f.debugLabel));
        },
      );
    } finally {
      _isMutating = false;
    }
  }

  /// Helper to get base effect for ActionReport (mirrors CareActionService logic).
  ActionEffect _getBaseEffectForReport(GameConfig config, CareActionType type) {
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

  /// Periodic tick for in-session stat updates.
  /// Only commits if pet.states actually changed (preserves fractional deltas).
  /// Does not update lastSeenUtc if no change occurred.
  /// Respects mutation guard: skips tick if mutation is in progress.
  Future<void> tickInSession() async {
    // Guard: skip tick if mutation is in progress
    if (_isMutating) {
      logger.d("tickInSession: skipped (mutation in progress)");
      return;
    }

    final currentGameState = state.maybeWhen(
      ready: (gameState, _, __) => gameState,
      orElse: () => null,
    );
    if (currentGameState == null) return;

    final nowUtc = _clock.now().toUtc();
    final config = currentGameState.configSnapshot;

    // Apply progression to get candidate state
    final candidate = _timeProgression.apply(currentGameState, config, nowUtc);

    // Compare states: only commit if actually changed
    final currentStates = currentGameState.pet.states;
    final candidateStates = candidate.pet.states;

    final statesChanged =
        currentStates.hunger != candidateStates.hunger ||
        currentStates.dirtiness != candidateStates.dirtiness ||
        currentStates.boredom != candidateStates.boredom;

    if (!statesChanged) {
      // No change: do nothing (preserve fractional delta, no emit, no persist)
      return;
    }

    // States changed: commit the update
    logger.d(
      "tickInSession COMMIT: hunger ${currentStates.hunger}->${candidateStates.hunger}, "
      "dirtiness ${currentStates.dirtiness}->${candidateStates.dirtiness}, "
      "boredom ${currentStates.boredom}->${candidateStates.boredom}",
    );

    // Generate progression report
    final report = _generateProgressionReport(currentGameState, config, nowUtc);

    // Persist and emit
    final saved = await _repo.write(candidate);
    saved.when(
      ok: (_) {
        final existingActionReport = state.maybeWhen(
          ready: (_, __, actionReport) => actionReport,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: candidate,
            lastProgressionReport: report,
            lastActionReport: existingActionReport,
          ),
        );
      },
      err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
    );
  }

  /// Applies cosmetics to pet and updates GameState.
  Future<void> applyCosmetics(EquippedCosmetics cosmetics) async {
    final currentGameState = state.maybeWhen(
      ready: (gameState, _, __) => gameState,
      orElse: () => null,
    );
    if (currentGameState == null) return;

    var pet = currentGameState.pet;

    // Apply each cosmetic slot (including nulls to remove)
    final slots = [
      (CosmeticSlot.head, cosmetics.head),
      (CosmeticSlot.face, cosmetics.face),
      (CosmeticSlot.paws, cosmetics.paws),
      (CosmeticSlot.back, cosmetics.back),
      (CosmeticSlot.hand, cosmetics.hand),
    ];

    for (final (slot, item) in slots) {
      // Only apply if changed
      final currentItem = switch (slot) {
        CosmeticSlot.head => pet.cosmetics.head,
        CosmeticSlot.face => pet.cosmetics.face,
        CosmeticSlot.paws => pet.cosmetics.paws,
        CosmeticSlot.back => pet.cosmetics.back,
        CosmeticSlot.hand => pet.cosmetics.hand,
      };
      if (currentItem?.value != item?.value) {
        final res = await _applyCosmetic(ApplyCosmeticParams(pet: pet, slot: slot, item: item));
        res.when(
          ok: (updated) => pet = updated,
          err: (e) => logger.e("applyCosmetics: failed to apply $slot - ${e.debugLabel}"),
        );
      }
    }

    // Update GameState with new pet cosmetics and save through GameRepository
    // This ensures cosmetics are saved in the same place as GameState
    final updatedGameState = currentGameState.copyWith(pet: pet);
    final saved = await _repo.write(updatedGameState);
    saved.when(
      ok: (_) {
        // Emit updated state with cosmetics
        final existingProgressionReport = state.maybeWhen(
          ready: (_, report, __) => report,
          orElse: () => null,
        );
        final existingActionReport = state.maybeWhen(
          ready: (_, __, actionReport) => actionReport,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: updatedGameState,
            lastProgressionReport: existingProgressionReport,
            lastActionReport: existingActionReport,
          ),
        );
      },
      err: (f) => logger.e("applyCosmetics: failed to save GameState - ${f.debugLabel}"),
    );
  }

  /// Applies states to pet and updates GameState.
  Future<void> applyStates(PetStates states) async {
    final currentGameState = state.maybeWhen(
      ready: (gameState, _, __) => gameState,
      orElse: () => null,
    );
    if (currentGameState == null) return;

    var pet = currentGameState.pet;
    final res = await _setPetStates(SetPetStatesParams(pet: pet, states: states));
    res.when(
      ok: (updated) => pet = updated,
      err: (e) => logger.e("applyStates: failed to apply states - ${e.debugLabel}"),
    );

    // Update GameState with new pet states and save through GameRepository
    final updatedGameState = currentGameState.copyWith(pet: pet);
    final saved = await _repo.write(updatedGameState);
    saved.when(
      ok: (_) {
        // Emit updated state with new states
        final existingProgressionReport = state.maybeWhen(
          ready: (_, report, __) => report,
          orElse: () => null,
        );
        final existingActionReport = state.maybeWhen(
          ready: (_, __, actionReport) => actionReport,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: updatedGameState,
            lastProgressionReport: existingProgressionReport,
            lastActionReport: existingActionReport,
          ),
        );
      },
      err: (f) => logger.e("applyStates: failed to save GameState - ${f.debugLabel}"),
    );
  }
}
