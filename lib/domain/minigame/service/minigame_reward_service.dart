import "package:injectable/injectable.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/minigame/entity/mini_game_outcome.dart";

/// Pure domain service for computing minigame rewards.
/// No Flutter dependencies.
@lazySingleton
class MinigameRewardService {
  /// Computes reward based on outcome and config.
  /// Formula: soft = clamp(baseSoft + outcome.score * softPerScore, 0..maxSoft)
  RewardResult compute({
    required MiniGameOutcome outcome,
    required GameConfig config,
  }) {
    final rewardsConfig = config.rewards.minigame;
    final baseSoft = rewardsConfig.baseSoft;
    final softPerScore = rewardsConfig.softPerScore;
    final maxSoft = rewardsConfig.maxSoft;

    // Calculate raw reward
    final rawSoft = baseSoft + (outcome.score * softPerScore);

    // Clamp to valid range
    final softDelta = rawSoft.clamp(0, maxSoft);

    return RewardResult(softDelta: softDelta);
  }
}

/// Result of reward computation.
class RewardResult {
  final int softDelta;

  RewardResult({required this.softDelta});
}

