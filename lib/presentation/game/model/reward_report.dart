import "package:freezed_annotation/freezed_annotation.dart";
import "package:temo_one/domain/minigame/entity/mini_game_outcome.dart";

part "reward_report.freezed.dart";

/// Runtime-only diagnostic report for minigame reward computation.
/// Not persisted, only in-memory for debugging/diagnostics.
@freezed
abstract class RewardReport with _$RewardReport {
  const factory RewardReport({
    required MiniGameOutcome outcome,
    required int softDelta,
    required int walletBefore,
    required int walletAfter,
    required DateTime nowUtc,
    required bool commitPerformed,
  }) = _RewardReport;
}

