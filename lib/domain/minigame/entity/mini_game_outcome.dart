import "package:freezed_annotation/freezed_annotation.dart";

part "mini_game_outcome.freezed.dart";

/// Outcome of a minigame session (contract between Flame and App).
/// Pure domain entity - no Flutter dependencies.
/// Does NOT contain currency/rewards - those are computed via RewardService.
@freezed
abstract class MiniGameOutcome with _$MiniGameOutcome {
  const MiniGameOutcome._();

  const factory MiniGameOutcome({
    required int score,
    required Duration duration,
    required bool completed,
    @Default(0) int collected,
  }) = _MiniGameOutcome;
}

