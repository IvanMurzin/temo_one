import "package:injectable/injectable.dart";
import "package:temo_one/core/utils/result.dart";
import "package:temo_one/data/game/datasource/game_local_datasource.dart";
import "package:temo_one/data/game/mapper/game_mapper.dart";
import "package:temo_one/data/game/persistence/save_schema_version.dart";
import "package:temo_one/domain/game/entity/game_state.dart";
import "package:temo_one/domain/game/repository/game_repository.dart";

@LazySingleton(as: GameRepository)
class GameRepositoryImpl implements GameRepository {
  final GameLocalDataSource _ds;
  final GameMapper _mapper;

  GameRepositoryImpl(this._ds, this._mapper);

  @override
  AsyncResult<GameState?> read() async {
    final rawRes = await _ds.readRaw();

    return rawRes.when(
      ok: (rawJson) async {
        // No save exists: return null (caller will create new)
        if (rawJson == null) {
          return const Result.ok(null);
        }

        // Check schema version: if mismatch, clear save and return null
        final version = rawJson["schemaVersion"] as int?;
        if (version == null || version != kSaveSchemaVersion) {
          // Schema mismatch: clear save and let caller recreate
          await _ds.clear();
          return const Result.ok(null);
        }

        // Map DTO to domain
        try {
          final saveDto = _ds.parseSaveDto(rawJson);
          final gameState = _mapper.toDomain(saveDto);
          return Result.ok(gameState);
        } catch (_) {
          // Parse/mapping failed: clear save and return null
          await _ds.clear();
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
