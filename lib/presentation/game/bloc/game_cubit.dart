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
import "package:temo_one/domain/pet/service/pet_condition_service.dart";
import "package:temo_one/domain/pet/service/pet_dna_generator.dart";
import "package:temo_one/domain/pet/service/pet_seed_generator.dart";
import "package:temo_one/domain/pet/usecase/apply_cosmetic_usecase.dart";
import "package:temo_one/domain/pet/usecase/ensure_pet_exists_usecase.dart";
import "package:temo_one/domain/pet/usecase/set_pet_states_usecase.dart";
import "package:temo_one/domain/pet/value_object/pet_id.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/game/bloc/pet_feedback_event.dart";
import "package:temo_one/domain/minigame/entity/mini_game_outcome.dart";
import "package:temo_one/domain/minigame/service/minigame_reward_service.dart";
import "package:temo_one/presentation/game/model/action_report.dart";
import "package:temo_one/presentation/game/model/progression_report.dart";
import "package:temo_one/presentation/game/model/reward_report.dart";
import "package:temo_one/presentation/game/model/store_report.dart";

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
  final MinigameRewardService _rewardService;

  bool _hasLoadedOnce = false;
  bool _isMutating = false;
  int _feedbackEventCounter = 0;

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
    this._rewardService,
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

          final beforeProgression = withConfig.pet.states;
          final progressed = _timeProgression.apply(withConfig, config, nowUtc);

          // Debug: log AFTER state in load()
          final after = progressed.pet.states;
          logger.d(
            "load() applyTimeProgression AFTER:\n"
            "  lastSeenUtc: ${progressed.lastSeenUtc}\n"
            "  states: hunger=${after.hunger}, dirtiness=${after.dirtiness}, boredom=${after.boredom}",
          );

          // Generate feedback event if stats changed
          final feedbackEvent = _generateFeedbackEvent(
            before: beforeProgression,
            after: progressed.pet.states,
            config: config,
            nowUtc: nowUtc,
            source: PetFeedbackSource.progression,
            actionType: null,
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
                  lastRewardReport: null,
                  lastStoreReport: null,
                  lastPetFeedbackEvent: feedbackEvent,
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
                    lastRewardReport: null,
                    lastStoreReport: null,
                    lastPetFeedbackEvent: null, // No stats change for new pet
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
    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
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
        final existingProgressionReport = state.maybeMap(
          ready: (state) => state.lastProgressionReport,
          orElse: () => null,
        );
        final existingActionReport = state.maybeMap(
          ready: (state) => state.lastActionReport,
          orElse: () => null,
        );
        final existingRewardReport = state.maybeMap(
          ready: (state) => state.lastRewardReport,
          orElse: () => null,
        );
        final existingFeedbackEvent = state.maybeMap(
          ready: (state) => state.lastPetFeedbackEvent,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: updatedGameState,
            lastProgressionReport: existingProgressionReport,
            lastActionReport: existingActionReport,
            lastRewardReport: existingRewardReport,
            lastStoreReport: null,
            lastPetFeedbackEvent: existingFeedbackEvent,
          ),
        );
      },
      err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
    );
  }

  /// Adds debug money (+10 soft currency) to wallet.
  /// For debug purposes only.
  Future<void> addDebugMoney() async {
    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
    if (currentGameState == null) return;

    final newWallet = Wallet(softCurrency: currentGameState.wallet.softCurrency + 100);
    final updatedGameState = currentGameState.copyWith(wallet: newWallet);

    final saved = await _repo.write(updatedGameState);
    saved.when(
      ok: (_) {
        final existingProgressionReport = state.maybeMap(
          ready: (state) => state.lastProgressionReport,
          orElse: () => null,
        );
        final existingActionReport = state.maybeMap(
          ready: (state) => state.lastActionReport,
          orElse: () => null,
        );
        final existingRewardReport = state.maybeMap(
          ready: (state) => state.lastRewardReport,
          orElse: () => null,
        );
        final existingStoreReport = state.maybeMap(
          ready: (state) => state.lastStoreReport,
          orElse: () => null,
        );
        final existingFeedbackEvent = state.maybeMap(
          ready: (state) => state.lastPetFeedbackEvent,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: updatedGameState,
            lastProgressionReport: existingProgressionReport,
            lastActionReport: existingActionReport,
            lastRewardReport: existingRewardReport,
            lastStoreReport: existingStoreReport,
            lastPetFeedbackEvent: existingFeedbackEvent,
          ),
        );
      },
      err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
    );
  }

  Future<void> applyTimeProgression() async {
    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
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

    // Generate feedback event if stats changed
    final feedbackEvent = _generateFeedbackEvent(
      before: before,
      after: progressed.pet.states,
      config: config,
      nowUtc: nowUtc,
      source: PetFeedbackSource.progression,
      actionType: null,
    );

    final saved = await _repo.write(progressed);
    saved.when(
      ok: (_) {
        // Ensure we emit the UPDATED GameState (with progressed pet.states)
        // Do NOT emit a state where only ProgressionReport changes
        logger.d(
          "applyTimeProgression EMIT: emitting progressed GameState with hunger=${progressed.pet.states.hunger}, dirtiness=${progressed.pet.states.dirtiness}, boredom=${progressed.pet.states.boredom}",
        );
        final existingActionReport = state.maybeMap(
          ready: (state) => state.lastActionReport,
          orElse: () => null,
        );
        final existingRewardReport = state.maybeMap(
          ready: (state) => state.lastRewardReport,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: progressed,
            lastProgressionReport: report,
            lastActionReport: existingActionReport,
            lastRewardReport: existingRewardReport,
            lastStoreReport: null,
            lastPetFeedbackEvent: feedbackEvent,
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

    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
    if (currentGameState == null) return;

    // Apply progression (same logic as applyTimeProgression)
    await applyTimeProgression();
  }

  /// Checks if a care action can be performed.
  /// Returns false if:
  /// - State is not ready
  /// - Mutation is in progress
  /// - Primary stat for the action is already at best (0)
  bool canPerformCareAction(CareActionType type) {
    // Check if state is ready
    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
    if (currentGameState == null) {
      return false;
    }

    // Check if mutation is in progress
    if (_isMutating) {
      return false;
    }

    // Check if primary stat is already at best (0)
    final states = currentGameState.pet.states;
    switch (type) {
      case CareActionType.feed:
        return states.hunger > 0;
      case CareActionType.clean:
        return states.dirtiness > 0;
      case CareActionType.play:
        return states.boredom > 0;
    }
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

    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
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

      // Step 4: Generate feedback event (before action vs after action)
      final feedbackEvent = _generateFeedbackEvent(
        before: beforeAction,
        after: actionResult.next.pet.states,
        config: config,
        nowUtc: nowUtc,
        source: PetFeedbackSource.action,
        actionType: type,
      );

      // Step 5: Persist and emit
      final saved = await _repo.write(actionResult.next);
      saved.when(
        ok: (_) {
          final existingProgressionReport = state.maybeMap(
            ready: (state) => state.lastProgressionReport,
            orElse: () => null,
          );
          final existingRewardReport = state.maybeMap(
            ready: (state) => state.lastRewardReport,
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
              lastRewardReport: existingRewardReport,
              lastStoreReport: null,
              lastPetFeedbackEvent: feedbackEvent,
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

  /// Generates PetFeedbackEvent from before/after states.
  /// Only creates event if stats actually changed.
  PetFeedbackEvent? _generateFeedbackEvent({
    required PetStates before,
    required PetStates after,
    required GameConfig config,
    required DateTime nowUtc,
    required PetFeedbackSource source,
    CareActionType? actionType,
  }) {
    // Check if stats actually changed
    final statsChanged =
        before.hunger != after.hunger ||
        before.dirtiness != after.dirtiness ||
        before.boredom != after.boredom;

    if (!statsChanged) {
      return null;
    }

    // Calculate deltas (badness deltas: positive = worse, negative = better)
    final hungerDelta = after.hunger - before.hunger;
    final dirtinessDelta = after.dirtiness - before.dirtiness;
    final boredomDelta = after.boredom - before.boredom;

    // Check hit min/max (only if stat changed AND reached boundary)
    final hungerHitMin = before.hunger != after.hunger && after.hunger == 0;
    final hungerHitMax = before.hunger != after.hunger && after.hunger == 100;
    final dirtinessHitMin = before.dirtiness != after.dirtiness && after.dirtiness == 0;
    final dirtinessHitMax = before.dirtiness != after.dirtiness && after.dirtiness == 100;
    final boredomHitMin = before.boredom != after.boredom && after.boredom == 0;
    final boredomHitMax = before.boredom != after.boredom && after.boredom == 100;

    // Check threshold crossings using PetConditionService
    final conditionService = PetConditionService();
    final beforeHungry = conditionService.isHungry(before, config);
    final afterHungry = conditionService.isHungry(after, config);
    final beforeDirty = conditionService.isDirty(before, config);
    final afterDirty = conditionService.isDirty(after, config);
    final beforeBored = conditionService.isBored(before, config);
    final afterBored = conditionService.isBored(after, config);

    final hungryBecameTrue = !beforeHungry && afterHungry;
    final hungryBecameFalse = beforeHungry && !afterHungry;
    final dirtyBecameTrue = !beforeDirty && afterDirty;
    final dirtyBecameFalse = beforeDirty && !afterDirty;
    final boredBecameTrue = !beforeBored && afterBored;
    final boredBecameFalse = beforeBored && !afterBored;

    // Generate unique ID
    _feedbackEventCounter++;
    final id = "${nowUtc.millisecondsSinceEpoch}-$_feedbackEventCounter";

    return PetFeedbackEvent(
      id: id,
      nowUtc: nowUtc,
      source: source,
      actionType: actionType,
      hungerDelta: hungerDelta,
      dirtinessDelta: dirtinessDelta,
      boredomDelta: boredomDelta,
      hungerHitMin: hungerHitMin,
      hungerHitMax: hungerHitMax,
      dirtinessHitMin: dirtinessHitMin,
      dirtinessHitMax: dirtinessHitMax,
      boredomHitMin: boredomHitMin,
      boredomHitMax: boredomHitMax,
      hungryBecameTrue: hungryBecameTrue,
      hungryBecameFalse: hungryBecameFalse,
      dirtyBecameTrue: dirtyBecameTrue,
      dirtyBecameFalse: dirtyBecameFalse,
      boredBecameTrue: boredBecameTrue,
      boredBecameFalse: boredBecameFalse,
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

    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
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

    // Generate feedback event (stats changed, so event will be created)
    final feedbackEvent = _generateFeedbackEvent(
      before: currentStates,
      after: candidateStates,
      config: config,
      nowUtc: nowUtc,
      source: PetFeedbackSource.progression,
      actionType: null,
    );

    // Persist and emit
    final saved = await _repo.write(candidate);
    saved.when(
      ok: (_) {
        final existingActionReport = state.maybeMap(
          ready: (state) => state.lastActionReport,
          orElse: () => null,
        );
        final existingRewardReport = state.maybeMap(
          ready: (state) => state.lastRewardReport,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: candidate,
            lastProgressionReport: report,
            lastActionReport: existingActionReport,
            lastRewardReport: existingRewardReport,
            lastStoreReport: null,
            lastPetFeedbackEvent: feedbackEvent,
          ),
        );
      },
      err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
    );
  }

  /// Buys a shop item and adds it to inventory, deducting soft currency.
  /// Returns true if purchase was successful, false otherwise.
  Future<bool> buyShopItem(String itemId) async {
    if (_isMutating) {
      logger.d("buyShopItem: skipped (mutation already in progress)");
      return false;
    }

    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
    if (currentGameState == null) return false;

    // Find item in shop config
    final shopItem = currentGameState.configSnapshot.shop.items.firstWhere(
      (item) => item.id == itemId,
      orElse: () => throw StateError("Shop item not found: $itemId"),
    );

    // Check if player has enough coins
    final walletBefore = currentGameState.wallet.softCurrency;
    if (walletBefore < shopItem.priceSoft) {
      // Create StoreReport for insufficient funds
      final storeReport = StoreReport(
        operation: "buy",
        itemId: itemId,
        slot: shopItem.slot,
        walletBefore: walletBefore,
        walletAfter: walletBefore,
        success: false,
        errorMessage: "Insufficient funds",
      );

      // Emit state with failed report
      final existingProgressionReport = state.maybeMap(
        ready: (state) => state.lastProgressionReport,
        orElse: () => null,
      );
      final existingActionReport = state.maybeMap(
        ready: (state) => state.lastActionReport,
        orElse: () => null,
      );
      final existingRewardReport = state.maybeMap(
        ready: (state) => state.lastRewardReport,
        orElse: () => null,
      );
      final existingFeedbackEvent = state.maybeMap(
        ready: (state) => state.lastPetFeedbackEvent,
        orElse: () => null,
      );
      emit(
        GameCubitState.ready(
          gameState: currentGameState,
          lastProgressionReport: existingProgressionReport,
          lastActionReport: existingActionReport,
          lastRewardReport: existingRewardReport,
          lastStoreReport: storeReport,
          lastPetFeedbackEvent: existingFeedbackEvent,
        ),
      );
      logger.d("buyShopItem: insufficient funds - need ${shopItem.priceSoft}, have $walletBefore");
      return false;
    }

    _isMutating = true;
    try {
      // Deduct price from wallet
      final newWallet = Wallet(
        softCurrency: currentGameState.wallet.softCurrency - shopItem.priceSoft,
      );

      // Add item to inventory (increment count if already owned)
      final currentCount = currentGameState.inventory.items[itemId] ?? 0;
      final newInventoryItems = Map<String, int>.from(currentGameState.inventory.items);
      newInventoryItems[itemId] = currentCount + 1;
      final newInventory = Inventory(items: newInventoryItems);

      // Update GameState
      final updatedGameState = currentGameState.copyWith(
        wallet: newWallet,
        inventory: newInventory,
      );

      // Save
      final saved = await _repo.write(updatedGameState);
      return saved.when(
        ok: (_) {
          // Create StoreReport
          final storeReport = StoreReport(
            operation: "buy",
            itemId: itemId,
            slot: shopItem.slot,
            walletBefore: walletBefore,
            walletAfter: newWallet.softCurrency,
            success: true,
          );

          // Emit updated state
          final existingProgressionReport = state.maybeMap(
            ready: (state) => state.lastProgressionReport,
            orElse: () => null,
          );
          final existingActionReport = state.maybeMap(
            ready: (state) => state.lastActionReport,
            orElse: () => null,
          );
          final existingRewardReport = state.maybeMap(
            ready: (state) => state.lastRewardReport,
            orElse: () => null,
          );
          final existingFeedbackEvent = state.maybeMap(
            ready: (state) => state.lastPetFeedbackEvent,
            orElse: () => null,
          );
          emit(
            GameCubitState.ready(
              gameState: updatedGameState,
              lastProgressionReport: existingProgressionReport,
              lastActionReport: existingActionReport,
              lastRewardReport: existingRewardReport,
              lastStoreReport: storeReport,
              lastPetFeedbackEvent: existingFeedbackEvent,
            ),
          );
          logger.d("buyShopItem: purchased $itemId successfully");
          return true;
        },
        err: (f) {
          // Create StoreReport for failed purchase
          final storeReport = StoreReport(
            operation: "buy",
            itemId: itemId,
            slot: shopItem.slot,
            walletBefore: walletBefore,
            walletAfter: walletBefore,
            success: false,
            errorMessage: f.debugLabel,
          );

          // Emit state with failed report
          final existingProgressionReport = state.maybeMap(
            ready: (state) => state.lastProgressionReport,
            orElse: () => null,
          );
          final existingActionReport = state.maybeMap(
            ready: (state) => state.lastActionReport,
            orElse: () => null,
          );
          final existingRewardReport = state.maybeMap(
            ready: (state) => state.lastRewardReport,
            orElse: () => null,
          );
          final existingFeedbackEvent = state.maybeMap(
            ready: (state) => state.lastPetFeedbackEvent,
            orElse: () => null,
          );
          final currentState = state.maybeMap(
            ready: (state) => state.gameState,
            orElse: () => currentGameState,
          );
          emit(
            GameCubitState.ready(
              gameState: currentState,
              lastProgressionReport: existingProgressionReport,
              lastActionReport: existingActionReport,
              lastRewardReport: existingRewardReport,
              lastStoreReport: storeReport,
              lastPetFeedbackEvent: existingFeedbackEvent,
            ),
          );
          logger.e("buyShopItem: failed to save - ${f.debugLabel}");
          return false;
        },
      );
    } finally {
      _isMutating = false;
    }
  }

  /// Unequips a cosmetic item from the pet.
  /// The item must be owned (or at least equipped).
  Future<bool> unequipShopItem(String itemId) async {
    if (_isMutating) {
      logger.d("unequipShopItem: skipped (mutation already in progress)");
      return false;
    }

    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
    if (currentGameState == null) return false;

    // Find item in shop config to get slot
    final shopItem = currentGameState.configSnapshot.shop.items.firstWhere(
      (item) => item.id == itemId,
      orElse: () => throw StateError("Shop item not found: $itemId"),
    );

    // Convert AccessorySlot to CosmeticSlot enum
    final slot = switch (shopItem.slot) {
      AccessorySlot.head => CosmeticSlot.head,
      AccessorySlot.face => CosmeticSlot.face,
      AccessorySlot.back => CosmeticSlot.back,
      AccessorySlot.hand => CosmeticSlot.hand,
      AccessorySlot.neck => CosmeticSlot.neck,
    };

    // Check if item is equipped in this slot
    final currentItem = switch (slot) {
      CosmeticSlot.head => currentGameState.pet.cosmetics.head,
      CosmeticSlot.face => currentGameState.pet.cosmetics.face,
      CosmeticSlot.back => currentGameState.pet.cosmetics.back,
      CosmeticSlot.paws => currentGameState.pet.cosmetics.paws,
      CosmeticSlot.hand => currentGameState.pet.cosmetics.hand,
      CosmeticSlot.neck => currentGameState.pet.cosmetics.neck,
    };

    final walletBefore = currentGameState.wallet.softCurrency;
    if (currentItem?.value != shopItem.accessoryKey) {
      // Item is not equipped in this slot
      final storeReport = StoreReport(
        operation: "unequip",
        itemId: itemId,
        slot: shopItem.slot,
        walletBefore: walletBefore,
        walletAfter: walletBefore,
        success: false,
        errorMessage: "Item not equipped",
      );

      // Emit state with failed report
      final existingProgressionReport = state.maybeMap(
        ready: (state) => state.lastProgressionReport,
        orElse: () => null,
      );
      final existingActionReport = state.maybeMap(
        ready: (state) => state.lastActionReport,
        orElse: () => null,
      );
      final existingRewardReport = state.maybeMap(
        ready: (state) => state.lastRewardReport,
        orElse: () => null,
      );
      final existingFeedbackEvent = state.maybeMap(
        ready: (state) => state.lastPetFeedbackEvent,
        orElse: () => null,
      );
      emit(
        GameCubitState.ready(
          gameState: currentGameState,
          lastProgressionReport: existingProgressionReport,
          lastActionReport: existingActionReport,
          lastRewardReport: existingRewardReport,
          lastStoreReport: storeReport,
          lastPetFeedbackEvent: existingFeedbackEvent,
        ),
      );
      logger.d("unequipShopItem: item not equipped - $itemId");
      return false;
    }

    _isMutating = true;
    try {
      var pet = currentGameState.pet;

      // Apply null cosmetic to clear the slot
      final res = await _applyCosmetic(ApplyCosmeticParams(pet: pet, slot: slot, item: null));
      return res.when(
        ok: (updatedPet) async {
          // Update GameState with new pet cosmetics
          final updatedGameState = currentGameState.copyWith(pet: updatedPet);

          // Save
          final saved = await _repo.write(updatedGameState);
          return saved.when(
            ok: (_) {
              // Create StoreReport
              final storeReport = StoreReport(
                operation: "unequip",
                itemId: itemId,
                slot: shopItem.slot,
                walletBefore: walletBefore,
                walletAfter: walletBefore, // Wallet unchanged for unequip
                success: true,
              );

              // Emit updated state
              final existingProgressionReport = state.maybeMap(
                ready: (state) => state.lastProgressionReport,
                orElse: () => null,
              );
              final existingActionReport = state.maybeMap(
                ready: (state) => state.lastActionReport,
                orElse: () => null,
              );
              final existingRewardReport = state.maybeMap(
                ready: (state) => state.lastRewardReport,
                orElse: () => null,
              );
              final existingFeedbackEvent = state.maybeMap(
                ready: (state) => state.lastPetFeedbackEvent,
                orElse: () => null,
              );
              emit(
                GameCubitState.ready(
                  gameState: updatedGameState,
                  lastProgressionReport: existingProgressionReport,
                  lastActionReport: existingActionReport,
                  lastRewardReport: existingRewardReport,
                  lastStoreReport: storeReport,
                  lastPetFeedbackEvent: existingFeedbackEvent,
                ),
              );
              logger.d("unequipShopItem: unequipped $itemId successfully");
              return true;
            },
            err: (f) {
              // Create StoreReport for failed unequip
              final storeReport = StoreReport(
                operation: "unequip",
                itemId: itemId,
                slot: shopItem.slot,
                walletBefore: walletBefore,
                walletAfter: walletBefore,
                success: false,
                errorMessage: f.debugLabel,
              );

              // Emit state with failed report
              final existingProgressionReport = state.maybeMap(
                ready: (state) => state.lastProgressionReport,
                orElse: () => null,
              );
              final existingActionReport = state.maybeMap(
                ready: (state) => state.lastActionReport,
                orElse: () => null,
              );
              final existingRewardReport = state.maybeMap(
                ready: (state) => state.lastRewardReport,
                orElse: () => null,
              );
              final existingFeedbackEvent = state.maybeMap(
                ready: (state) => state.lastPetFeedbackEvent,
                orElse: () => null,
              );
              final currentState = state.maybeMap(
                ready: (state) => state.gameState,
                orElse: () => currentGameState,
              );
              emit(
                GameCubitState.ready(
                  gameState: currentState,
                  lastProgressionReport: existingProgressionReport,
                  lastActionReport: existingActionReport,
                  lastRewardReport: existingRewardReport,
                  lastStoreReport: storeReport,
                  lastPetFeedbackEvent: existingFeedbackEvent,
                ),
              );
              logger.e("unequipShopItem: failed to save - ${f.debugLabel}");
              return false;
            },
          );
        },
        err: (e) {
          // Create StoreReport for failed cosmetic removal
          final storeReport = StoreReport(
            operation: "unequip",
            itemId: itemId,
            slot: shopItem.slot,
            walletBefore: walletBefore,
            walletAfter: walletBefore,
            success: false,
            errorMessage: e.debugLabel,
          );

          // Emit state with failed report
          final existingProgressionReport = state.maybeMap(
            ready: (state) => state.lastProgressionReport,
            orElse: () => null,
          );
          final existingActionReport = state.maybeMap(
            ready: (state) => state.lastActionReport,
            orElse: () => null,
          );
          final existingRewardReport = state.maybeMap(
            ready: (state) => state.lastRewardReport,
            orElse: () => null,
          );
          final existingFeedbackEvent = state.maybeMap(
            ready: (state) => state.lastPetFeedbackEvent,
            orElse: () => null,
          );
          emit(
            GameCubitState.ready(
              gameState: currentGameState,
              lastProgressionReport: existingProgressionReport,
              lastActionReport: existingActionReport,
              lastRewardReport: existingRewardReport,
              lastStoreReport: storeReport,
              lastPetFeedbackEvent: existingFeedbackEvent,
            ),
          );
          logger.e("unequipShopItem: failed to remove cosmetic - ${e.debugLabel}");
          return false;
        },
      );
    } finally {
      _isMutating = false;
    }
  }

  /// Equips a cosmetic item to the pet.
  /// The item must be owned (in inventory).
  Future<bool> equipShopItem(String itemId) async {
    if (_isMutating) {
      logger.d("equipShopItem: skipped (mutation already in progress)");
      return false;
    }

    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
    if (currentGameState == null) return false;

    // Check if item is owned
    final itemCount = currentGameState.inventory.items[itemId] ?? 0;
    final walletBefore = currentGameState.wallet.softCurrency;
    if (itemCount == 0) {
      // Find item in shop config to get slot for report
      final shopItem = currentGameState.configSnapshot.shop.items.firstWhere(
        (item) => item.id == itemId,
        orElse: () => throw StateError("Shop item not found: $itemId"),
      );

      // Create StoreReport for item not owned
      final storeReport = StoreReport(
        operation: "equip",
        itemId: itemId,
        slot: shopItem.slot,
        walletBefore: walletBefore,
        walletAfter: walletBefore,
        success: false,
        errorMessage: "Item not owned",
      );

      // Emit state with failed report
      final existingProgressionReport = state.maybeMap(
        ready: (state) => state.lastProgressionReport,
        orElse: () => null,
      );
      final existingActionReport = state.maybeMap(
        ready: (state) => state.lastActionReport,
        orElse: () => null,
      );
      final existingRewardReport = state.maybeMap(
        ready: (state) => state.lastRewardReport,
        orElse: () => null,
      );
      final existingFeedbackEvent = state.maybeMap(
        ready: (state) => state.lastPetFeedbackEvent,
        orElse: () => null,
      );
      emit(
        GameCubitState.ready(
          gameState: currentGameState,
          lastProgressionReport: existingProgressionReport,
          lastActionReport: existingActionReport,
          lastRewardReport: existingRewardReport,
          lastStoreReport: storeReport,
          lastPetFeedbackEvent: existingFeedbackEvent,
        ),
      );
      logger.d("equipShopItem: item not owned - $itemId");
      return false;
    }

    // Find item in shop config to get slot
    final shopItem = currentGameState.configSnapshot.shop.items.firstWhere(
      (item) => item.id == itemId,
      orElse: () => throw StateError("Shop item not found: $itemId"),
    );

    // Convert AccessorySlot to CosmeticSlot enum
    final slot = switch (shopItem.slot) {
      AccessorySlot.head => CosmeticSlot.head,
      AccessorySlot.face => CosmeticSlot.face,
      AccessorySlot.back => CosmeticSlot.back,
      AccessorySlot.hand => CosmeticSlot.hand,
      AccessorySlot.neck => CosmeticSlot.neck,
    };

    // Create CosmeticItemId
    final cosmeticItemId = CosmeticItemId(shopItem.accessoryKey);

    _isMutating = true;
    try {
      var pet = currentGameState.pet;

      // Apply cosmetic to pet
      final res = await _applyCosmetic(
        ApplyCosmeticParams(pet: pet, slot: slot, item: cosmeticItemId),
      );
      return res.when(
        ok: (updatedPet) async {
          // Update GameState with new pet cosmetics
          final updatedGameState = currentGameState.copyWith(pet: updatedPet);

          // Save
          final saved = await _repo.write(updatedGameState);
          return saved.when(
            ok: (_) {
              // Create StoreReport
              final storeReport = StoreReport(
                operation: "equip",
                itemId: itemId,
                slot: shopItem.slot,
                walletBefore: walletBefore,
                walletAfter: walletBefore, // Wallet unchanged for equip
                success: true,
              );

              // Emit updated state
              final existingProgressionReport = state.maybeMap(
                ready: (state) => state.lastProgressionReport,
                orElse: () => null,
              );
              final existingActionReport = state.maybeMap(
                ready: (state) => state.lastActionReport,
                orElse: () => null,
              );
              final existingRewardReport = state.maybeMap(
                ready: (state) => state.lastRewardReport,
                orElse: () => null,
              );
              final existingFeedbackEvent = state.maybeMap(
                ready: (state) => state.lastPetFeedbackEvent,
                orElse: () => null,
              );
              emit(
                GameCubitState.ready(
                  gameState: updatedGameState,
                  lastProgressionReport: existingProgressionReport,
                  lastActionReport: existingActionReport,
                  lastRewardReport: existingRewardReport,
                  lastStoreReport: storeReport,
                  lastPetFeedbackEvent: existingFeedbackEvent,
                ),
              );
              logger.d("equipShopItem: equipped $itemId successfully");
              return true;
            },
            err: (f) {
              // Create StoreReport for failed equip
              final storeReport = StoreReport(
                operation: "equip",
                itemId: itemId,
                slot: shopItem.slot,
                walletBefore: walletBefore,
                walletAfter: walletBefore,
                success: false,
                errorMessage: f.debugLabel,
              );

              // Emit state with failed report
              final existingProgressionReport = state.maybeMap(
                ready: (state) => state.lastProgressionReport,
                orElse: () => null,
              );
              final existingActionReport = state.maybeMap(
                ready: (state) => state.lastActionReport,
                orElse: () => null,
              );
              final existingRewardReport = state.maybeMap(
                ready: (state) => state.lastRewardReport,
                orElse: () => null,
              );
              final existingFeedbackEvent = state.maybeMap(
                ready: (state) => state.lastPetFeedbackEvent,
                orElse: () => null,
              );
              final currentState = state.maybeMap(
                ready: (state) => state.gameState,
                orElse: () => currentGameState,
              );
              emit(
                GameCubitState.ready(
                  gameState: currentState,
                  lastProgressionReport: existingProgressionReport,
                  lastActionReport: existingActionReport,
                  lastRewardReport: existingRewardReport,
                  lastStoreReport: storeReport,
                  lastPetFeedbackEvent: existingFeedbackEvent,
                ),
              );
              logger.e("equipShopItem: failed to save - ${f.debugLabel}");
              return false;
            },
          );
        },
        err: (e) {
          // Create StoreReport for failed cosmetic application
          final storeReport = StoreReport(
            operation: "equip",
            itemId: itemId,
            slot: shopItem.slot,
            walletBefore: walletBefore,
            walletAfter: walletBefore,
            success: false,
            errorMessage: e.debugLabel,
          );

          // Emit state with failed report
          final existingProgressionReport = state.maybeMap(
            ready: (state) => state.lastProgressionReport,
            orElse: () => null,
          );
          final existingActionReport = state.maybeMap(
            ready: (state) => state.lastActionReport,
            orElse: () => null,
          );
          final existingRewardReport = state.maybeMap(
            ready: (state) => state.lastRewardReport,
            orElse: () => null,
          );
          final existingFeedbackEvent = state.maybeMap(
            ready: (state) => state.lastPetFeedbackEvent,
            orElse: () => null,
          );
          emit(
            GameCubitState.ready(
              gameState: currentGameState,
              lastProgressionReport: existingProgressionReport,
              lastActionReport: existingActionReport,
              lastRewardReport: existingRewardReport,
              lastStoreReport: storeReport,
              lastPetFeedbackEvent: existingFeedbackEvent,
            ),
          );
          logger.e("equipShopItem: failed to apply cosmetic - ${e.debugLabel}");
          return false;
        },
      );
    } finally {
      _isMutating = false;
    }
  }

  /// Applies cosmetics to pet and updates GameState.
  Future<void> applyCosmetics(EquippedCosmetics cosmetics) async {
    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
    if (currentGameState == null) return;

    var pet = currentGameState.pet;

    // Apply each cosmetic slot (including nulls to remove)
    final slots = [
      (CosmeticSlot.head, cosmetics.head),
      (CosmeticSlot.face, cosmetics.face),
      (CosmeticSlot.paws, cosmetics.paws),
      (CosmeticSlot.back, cosmetics.back),
      (CosmeticSlot.hand, cosmetics.hand),
      (CosmeticSlot.neck, cosmetics.neck),
    ];

    for (final (slot, item) in slots) {
      // Only apply if changed
      final currentItem = switch (slot) {
        CosmeticSlot.head => pet.cosmetics.head,
        CosmeticSlot.face => pet.cosmetics.face,
        CosmeticSlot.paws => pet.cosmetics.paws,
        CosmeticSlot.back => pet.cosmetics.back,
        CosmeticSlot.hand => pet.cosmetics.hand,
        CosmeticSlot.neck => pet.cosmetics.neck,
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
        final existingProgressionReport = state.maybeMap(
          ready: (state) => state.lastProgressionReport,
          orElse: () => null,
        );
        final existingActionReport = state.maybeMap(
          ready: (state) => state.lastActionReport,
          orElse: () => null,
        );
        final existingRewardReport = state.maybeMap(
          ready: (state) => state.lastRewardReport,
          orElse: () => null,
        );
        final existingFeedbackEvent = state.maybeMap(
          ready: (state) => state.lastPetFeedbackEvent,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: updatedGameState,
            lastProgressionReport: existingProgressionReport,
            lastActionReport: existingActionReport,
            lastRewardReport: existingRewardReport,
            lastStoreReport: null,
            lastPetFeedbackEvent: existingFeedbackEvent,
          ),
        );
      },
      err: (f) => logger.e("applyCosmetics: failed to save GameState - ${f.debugLabel}"),
    );
  }

  /// Applies states to pet and updates GameState.
  Future<void> applyStates(PetStates states) async {
    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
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
        final existingProgressionReport = state.maybeMap(
          ready: (state) => state.lastProgressionReport,
          orElse: () => null,
        );
        final existingActionReport = state.maybeMap(
          ready: (state) => state.lastActionReport,
          orElse: () => null,
        );
        final existingRewardReport = state.maybeMap(
          ready: (state) => state.lastRewardReport,
          orElse: () => null,
        );
        final existingFeedbackEvent = state.maybeMap(
          ready: (state) => state.lastPetFeedbackEvent,
          orElse: () => null,
        );
        emit(
          GameCubitState.ready(
            gameState: updatedGameState,
            lastProgressionReport: existingProgressionReport,
            lastActionReport: existingActionReport,
            lastRewardReport: existingRewardReport,
            lastStoreReport: null,
            lastPetFeedbackEvent: existingFeedbackEvent,
          ),
        );
      },
      err: (f) => logger.e("applyStates: failed to save GameState - ${f.debugLabel}"),
    );
  }

  /// Preview reward amount for a minigame outcome without applying it.
  /// Non-mutating: uses current config snapshot to compute reward.
  /// Returns 0 if state is not ready or outcome is invalid.
  int previewMinigameReward(MiniGameOutcome outcome) {
    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
    if (currentGameState == null) return 0;

    final config = currentGameState.configSnapshot;
    final rewardResult = _rewardService.compute(outcome: outcome, config: config);
    return rewardResult.softDelta;
  }

  /// Applies minigame outcome and computes reward atomically.
  /// Protected by mutation guard to prevent race conditions.
  Future<void> applyMinigameOutcome(MiniGameOutcome outcome) async {
    // Guard: prevent concurrent mutations
    if (_isMutating) {
      logger.d("applyMinigameOutcome: skipped (mutation already in progress)");
      return;
    }

    final currentGameState = state.maybeMap(ready: (state) => state.gameState, orElse: () => null);
    if (currentGameState == null) return;

    _isMutating = true;
    try {
      final nowUtc = _clock.now().toUtc();
      final config = currentGameState.configSnapshot;

      // Step 1: Sync time progression first (same logic as performCareAction)
      logger.d(
        "applyMinigameOutcome BEFORE sync:\n"
        "  lastSeenUtc: ${currentGameState.lastSeenUtc}\n"
        "  nowUtc: $nowUtc",
      );

      final synced = _timeProgression.apply(currentGameState, config, nowUtc);

      logger.d(
        "applyMinigameOutcome AFTER sync:\n"
        "  lastSeenUtc: ${synced.lastSeenUtc}",
      );

      // Step 2: Compute reward
      final walletBefore = synced.wallet.softCurrency;
      final rewardResult = _rewardService.compute(outcome: outcome, config: config);
      final walletAfter = walletBefore + rewardResult.softDelta;

      logger.d(
        "applyMinigameOutcome reward computation:\n"
        "  outcome: score=${outcome.score}, duration=${outcome.duration}, completed=${outcome.completed}\n"
        "  walletBefore: $walletBefore\n"
        "  softDelta: ${rewardResult.softDelta}\n"
        "  walletAfter: $walletAfter",
      );

      // Step 3: Update wallet
      final updatedWallet = Wallet(softCurrency: walletAfter);
      final nextState = synced.copyWith(wallet: updatedWallet);

      // Step 4: Generate RewardReport
      final rewardReport = RewardReport(
        outcome: outcome,
        softDelta: rewardResult.softDelta,
        walletBefore: walletBefore,
        walletAfter: walletAfter,
        nowUtc: nowUtc,
        commitPerformed: true,
      );

      // Step 5: Persist and emit
      final saved = await _repo.write(nextState);
      saved.when(
        ok: (_) {
          final existingProgressionReport = state.maybeMap(
            ready: (state) => state.lastProgressionReport,
            orElse: () => null,
          );
          final existingActionReport = state.maybeMap(
            ready: (state) => state.lastActionReport,
            orElse: () => null,
          );
          final existingFeedbackEvent = state.maybeMap(
            ready: (state) => state.lastPetFeedbackEvent,
            orElse: () => null,
          );
          logger.d(
            "applyMinigameOutcome EMIT: emitting updated GameState with wallet=${nextState.wallet.softCurrency}",
          );
          emit(
            GameCubitState.ready(
              gameState: nextState,
              lastProgressionReport: existingProgressionReport,
              lastActionReport: existingActionReport,
              lastRewardReport: rewardReport,
              lastStoreReport: null,
              lastPetFeedbackEvent: existingFeedbackEvent,
            ),
          );
        },
        err: (f) {
          logger.e("applyMinigameOutcome: failed to save - ${f.debugLabel}");
          emit(GameCubitState.error(message: f.debugLabel));
        },
      );
    } finally {
      _isMutating = false;
    }
  }
}
