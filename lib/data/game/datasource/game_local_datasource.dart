import "package:injectable/injectable.dart";
import "package:temo_one/core/persistance/key_value_store.dart";
import "package:temo_one/core/persistance/storage_keys.dart";
import "package:temo_one/core/utils/result.dart";
import "package:temo_one/data/game/dto/save_game_dto.dart";

@lazySingleton
class GameLocalDataSource {
  final KeyValueStore _store;

  GameLocalDataSource(this._store);

  /// Reads raw JSON from storage.
  AsyncResult<Map<String, dynamic>?> readRaw() async {
    return _store.readJson(StorageKeys.gameState);
  }

  /// Parses raw JSON to SaveGameDto.
  SaveGameDto parseSaveDto(Map<String, dynamic> json) {
    return SaveGameDto.fromJson(json);
  }

  /// Writes SaveGameDto to storage.
  AsyncResult<void> write(SaveGameDto dto) {
    return _store.writeJson(StorageKeys.gameState, dto.toJson());
  }

  /// Clears save from storage.
  AsyncResult<void> clear() {
    return _store.delete(StorageKeys.gameState);
  }
}
