import "package:freezed_annotation/freezed_annotation.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/game/entity/inventory.dart";
import "package:temo_one/domain/game/entity/wallet.dart";
import "package:temo_one/domain/pet/entity/pet.dart";

part "game_state.freezed.dart";

@freezed
abstract class GameState with _$GameState {
  const GameState._();

  const factory GameState({
    required Pet pet,
    @Default(Wallet()) Wallet wallet,
    @Default(Inventory()) Inventory inventory,
    required GameConfig configSnapshot,
    required DateTime lastSeenUtc,
    @Default(false) bool isDebugPreviewEnabled,
  }) = _GameState;
}
