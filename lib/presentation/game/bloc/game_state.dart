import "package:freezed_annotation/freezed_annotation.dart";
import "package:temo_one/domain/game/entity/game_state.dart";
import "package:temo_one/presentation/game/bloc/pet_feedback_event.dart";
import "package:temo_one/presentation/game/model/action_report.dart";
import "package:temo_one/presentation/game/model/progression_report.dart";
import "package:temo_one/presentation/game/model/reward_report.dart";
import "package:temo_one/presentation/game/model/store_report.dart";

part "game_state.freezed.dart";

@freezed
abstract class GameCubitState with _$GameCubitState {
  const factory GameCubitState.initial() = _Initial;
  const factory GameCubitState.loading() = _Loading;
  const factory GameCubitState.ready({
    required GameState gameState,
    ProgressionReport? lastProgressionReport,
    ActionReport? lastActionReport,
    RewardReport? lastRewardReport,
    StoreReport? lastStoreReport,
    PetFeedbackEvent? lastPetFeedbackEvent,
  }) = _Ready;
  const factory GameCubitState.error({required String message}) = _Error;
}
