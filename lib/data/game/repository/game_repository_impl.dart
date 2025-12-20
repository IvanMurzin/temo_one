import "package:injectable/injectable.dart";
import "package:temo_one/core/utils/result.dart";
import "package:temo_one/data/game/datasource/game_local_datasource.dart";
import "package:temo_one/data/game/mapper/game_mapper.dart";
import "package:temo_one/data/game/migration/save_migrator.dart";
import "package:temo_one/domain/game/entity/game_state.dart";
import "package:temo_one/domain/game/repository/game_repository.dart";

@LazySingleton(as: GameRepository)
class GameRepositoryImpl implements GameRepository {
  final GameLocalDataSource _ds;
  final GameMapper _mapper;
  final SaveMigrator _migrator;

  GameRepositoryImpl(this._ds, this._mapper, this._migrator);

  @override
  AsyncResult<GameState?> read() async {
    final rawRes = await _ds.readRaw();

    return rawRes.when(
      ok: (rawJson) async {
        // No save exists: return null (caller will create new)
        if (rawJson == null) {
          return const Result.ok(null);
        }

        // Migrate to latest version
        final migrated = _migrator.migrate(rawJson);
        if (migrated == null) {
          // Corrupt/unreadable save: fallback strategy is to return null
          // and let the caller recreate via EnsurePetExistsUseCase.
          // This is safe because:
          // 1. We don't overwrite the corrupt save silently
          // 2. Caller (GameCubit) will create a fresh save
          // 3. User loses progress but app doesn't crash
          return const Result.ok(null);
        }

        // Map migrated DTO to domain
        try {
          final gameState = _mapper.toDomain(migrated);
          return Result.ok(gameState);
        } catch (_) {
          // Mapping failed: treat as corrupt
          return const Result.ok(null);
        }
      },
      err: (f) => Result.err(f),
    );
  }

  @override
  AsyncResult<void> write(GameState state) {
    final saveDto = _mapper.toSaveDto(state);
    return _ds.write(saveDto);
  }
}
