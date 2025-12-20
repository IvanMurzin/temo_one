import "package:temo_one/core/utils/result.dart";
import "package:temo_one/domain/game/entity/game_state.dart";

abstract interface class GameRepository {
  /// Returns null if game state not found.
  AsyncResult<GameState?> read();

  AsyncResult<void> write(GameState state);
}
