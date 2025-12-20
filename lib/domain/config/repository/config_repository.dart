import "package:temo_one/core/utils/result.dart";
import "package:temo_one/domain/game/entity/game_config.dart";

abstract interface class ConfigRepository {
  /// Loads game configuration.
  /// Source order: bundled asset JSON -> cached JSON (prefs) -> remote (future).
  AsyncResult<GameConfig> load();
}
