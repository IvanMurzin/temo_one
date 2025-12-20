import "package:flutter_bloc/flutter_bloc.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/core/time/clock.dart";
import "package:temo_one/core/utils/result.dart";
import "package:temo_one/core/utils/usecase.dart";
import "package:temo_one/domain/config/repository/config_repository.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/game/entity/game_state.dart" as domain;
import "package:temo_one/domain/game/entity/inventory.dart";
import "package:temo_one/domain/game/entity/wallet.dart";
import "package:temo_one/domain/game/repository/game_repository.dart";
import "package:temo_one/domain/game/service/time_progression_service.dart";
import "package:temo_one/domain/pet/entity/pet.dart";
import "package:temo_one/domain/pet/service/pet_dna_generator.dart";
import "package:temo_one/domain/pet/service/pet_seed_generator.dart";
import "package:temo_one/domain/pet/usecase/ensure_pet_exists_usecase.dart";
import "package:temo_one/domain/pet/value_object/pet_id.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";

@injectable
class GameCubit extends Cubit<GameCubitState> {
  final GameRepository _repo;
  final ConfigRepository _configRepo;
  final TimeProgressionService _timeProgression;
  final EnsurePetExistsUseCase _ensurePetExists;
  final PetSeedGenerator _seedGen;
  final PetDnaGenerator _dnaGen;
  final Clock _clock;

  GameCubit(
    this._repo,
    this._configRepo,
    this._timeProgression,
    this._ensurePetExists,
    this._seedGen,
    this._dnaGen,
    this._clock,
  ) : super(const GameCubitState.initial());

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
          final progressed = _timeProgression.apply(withConfig, config, nowUtc);

          // Persist the progressed state
          final saved = await _repo.write(progressed);
          saved.when(
            ok: (_) => emit(GameCubitState.ready(gameState: progressed)),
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

            final saved = await _repo.write(gameState);
            saved.when(
              ok: (_) => emit(GameCubitState.ready(gameState: gameState)),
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
    final currentGameState = state.maybeWhen(ready: (gameState) => gameState, orElse: () => null);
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
      ok: (_) => emit(GameCubitState.ready(gameState: updatedGameState)),
      err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
    );
  }

  Future<void> applyTimeProgression() async {
    final currentGameState = state.maybeWhen(ready: (gameState) => gameState, orElse: () => null);
    if (currentGameState == null) return;

    final nowUtc = _clock.now().toUtc();
    // configSnapshot is always present (required in GameState)
    final progressed = _timeProgression.apply(
      currentGameState,
      currentGameState.configSnapshot,
      nowUtc,
    );

    final saved = await _repo.write(progressed);
    saved.when(
      ok: (_) => emit(GameCubitState.ready(gameState: progressed)),
      err: (f) => emit(GameCubitState.error(message: f.debugLabel)),
    );
  }
}
