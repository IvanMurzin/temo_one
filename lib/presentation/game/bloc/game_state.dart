import "package:freezed_annotation/freezed_annotation.dart";
import "package:temo_one/domain/game/entity/game_state.dart";

part "game_state.freezed.dart";

@freezed
class GameCubitState with _$GameCubitState {
  const factory GameCubitState.initial() = _Initial;
  const factory GameCubitState.loading() = _Loading;
  const factory GameCubitState.ready({required GameState gameState}) = _Ready;
  const factory GameCubitState.error({required String message}) = _Error;
}
