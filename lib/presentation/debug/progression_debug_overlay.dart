import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "package:temo_one/domain/pet/service/pet_condition_service.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/game/bloc/pet_feedback_event.dart";
import "package:temo_one/presentation/game/model/action_report.dart";
import "package:temo_one/presentation/game/model/progression_report.dart";
import "package:temo_one/presentation/game/model/reward_report.dart";

/// Debug-only overlay showing ProgressionReport and threshold diagnostics.
/// Only visible in debug builds (kDebugMode).
class ProgressionDebugOverlay extends StatefulWidget {
  const ProgressionDebugOverlay({super.key});

  @override
  State<ProgressionDebugOverlay> createState() => _ProgressionDebugOverlayState();
}

class _ProgressionDebugOverlayState extends State<ProgressionDebugOverlay> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) return const SizedBox.shrink();

    return BlocSelector<GameCubit, GameCubitState, _DebugData?>(
      selector: (state) {
        return state.maybeMap(
          ready: (state) {
            final gameState = state.gameState;
            final states = gameState.pet.states;
            return _DebugData(
              report: state.lastProgressionReport,
              actionReport: state.lastActionReport,
              rewardReport: state.lastRewardReport,
              feedbackEvent: state.lastPetFeedbackEvent,
              hunger: states.hunger,
              dirtiness: states.dirtiness,
              boredom: states.boredom,
              thresholds: gameState.configSnapshot.thresholds,
              decay: gameState.configSnapshot.decay,
              wallet: gameState.wallet.softCurrency,
            );
          },
          orElse: () => null,
        );
      },
      builder: (context, data) {
        if (data == null) return const SizedBox.shrink();

        return Positioned(
          bottom: 8,
          right: 8,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(8),
            color: Colors.black.withValues(alpha: 0.85),
            child: InkWell(
              onTap: () => setState(() => _expanded = !_expanded),
              borderRadius: BorderRadius.circular(8),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _expanded ? 360 : 120,
                padding: const EdgeInsets.all(8),
                child: _expanded ? _ExpandedContent(data: data) : const _CollapsedContent(),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DebugData {
  final ProgressionReport? report;
  final ActionReport? actionReport;
  final RewardReport? rewardReport;
  final PetFeedbackEvent? feedbackEvent;
  final int hunger;
  final int dirtiness;
  final int boredom;
  final ThresholdsConfig thresholds;
  final DecayConfig decay;
  final int wallet;

  _DebugData({
    required this.report,
    required this.actionReport,
    required this.rewardReport,
    required this.feedbackEvent,
    required this.hunger,
    required this.dirtiness,
    required this.boredom,
    required this.thresholds,
    required this.decay,
    required this.wallet,
  });
}

class _CollapsedContent extends StatelessWidget {
  const _CollapsedContent();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.bug_report, color: Colors.orange, size: 16),
        SizedBox(width: 4),
        Text("Progression", style: TextStyle(color: Colors.white, fontSize: 11)),
      ],
    );
  }
}

class _ExpandedContent extends StatelessWidget {
  final _DebugData data;

  const _ExpandedContent({required this.data});

  String _formatDuration(Duration d) {
    final hours = d.inHours;
    final minutes = d.inMinutes % 60;
    if (hours > 0) {
      return "${hours}h ${minutes}m";
    }
    return "${minutes}m";
  }

  String _formatDateTime(DateTime dt) {
    return "${dt.hour.toString().padLeft(2, "0")}:${dt.minute.toString().padLeft(2, "0")}:${dt.second.toString().padLeft(2, "0")}";
  }

  @override
  Widget build(BuildContext context) {
    final report = data.report;
    final actionReport = data.actionReport;
    final thresholds = data.thresholds;
    final decay = data.decay;

    // Create minimal PetStates for condition service (only need hunger/dirtiness/boredom)
    final minimalStates = PetStates(
      hunger: data.hunger,
      dirtiness: data.dirtiness,
      boredom: data.boredom,
    );

    // Create minimal GameConfig for condition service (only need thresholds and decay)
    final minimalConfig = GameConfig(
      decay: decay,
      thresholds: thresholds,
      limits: const LimitsConfig(),
      rewards: const RewardsConfig(),
      shop: const ShopConfig(),
      actions: const ActionsConfig(
        feed: ActionConfig(),
        clean: ActionConfig(),
        play: ActionConfig(),
      ),
    );

    final conditionService = PetConditionService();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.bug_report, color: Colors.orange, size: 16),
            SizedBox(width: 4),
            Text(
              "Progression Debug",
              style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (report != null) ...[
          const Text(
            "Report:",
            style: TextStyle(color: Colors.orange, fontSize: 11, fontWeight: FontWeight.w600),
          ),
          _InfoRow("lastSeen", _formatDateTime(report.lastSeenUtcBefore)),
          _InfoRow("nowUtc", _formatDateTime(report.nowUtc)),
          _InfoRow("rawDelta", _formatDuration(report.rawDelta)),
          _InfoRow("appliedDelta", _formatDuration(report.appliedDelta)),
          _InfoRow("maxDeltaHours", "${report.maxDeltaHours.toStringAsFixed(1)}h"),
          _InfoRow("wasClamped", report.wasClamped.toString(), isWarning: report.wasClamped),
          _InfoRow(
            "timeAnomaly",
            report.timeAnomalyDetected.toString(),
            isWarning: report.timeAnomalyDetected,
          ),
          const SizedBox(height: 4),
        ] else
          const Text("No report yet", style: TextStyle(color: Colors.grey, fontSize: 10)),
        if (actionReport != null) ...[
          const Text(
            "Last Action:",
            style: TextStyle(color: Colors.blue, fontSize: 11, fontWeight: FontWeight.w600),
          ),
          _InfoRow("type", actionReport.actionType.name),
          _InfoRow("nowUtc", _formatDateTime(actionReport.nowUtc)),
          _InfoRow(
            "before",
            "H:${actionReport.beforeHunger} D:${actionReport.beforeDirtiness} B:${actionReport.beforeBoredom}",
          ),
          _InfoRow(
            "baseEffect",
            "H:${actionReport.baseEffect.hungerDelta} D:${actionReport.baseEffect.dirtinessDelta} B:${actionReport.baseEffect.boredomDelta}",
          ),
          _InfoRow(
            "appliedEffect",
            "H:${actionReport.appliedEffect.hungerDelta} D:${actionReport.appliedEffect.dirtinessDelta} B:${actionReport.appliedEffect.boredomDelta}",
            isWarning:
                actionReport.appliedEffect.hungerDelta == 0 &&
                actionReport.appliedEffect.dirtinessDelta == 0 &&
                actionReport.appliedEffect.boredomDelta == 0,
          ),
          if (actionReport.noOpReason != null)
            _InfoRow("noOpReason", actionReport.noOpReason!, isWarning: true),
          _InfoRow("commitPerformed", actionReport.commitPerformed.toString()),
          const SizedBox(height: 4),
        ],
        if (data.rewardReport != null) ...[
          const Text(
            "Last Reward:",
            style: TextStyle(color: Colors.amber, fontSize: 11, fontWeight: FontWeight.w600),
          ),
          _InfoRow("nowUtc", _formatDateTime(data.rewardReport!.nowUtc)),
          _InfoRow("score", "${data.rewardReport!.outcome.score}"),
          _InfoRow("duration", _formatDuration(data.rewardReport!.outcome.duration)),
          _InfoRow("completed", data.rewardReport!.outcome.completed.toString()),
          _InfoRow("softDelta", "+${data.rewardReport!.softDelta}"),
          _InfoRow("walletBefore", "${data.rewardReport!.walletBefore}"),
          _InfoRow("walletAfter", "${data.rewardReport!.walletAfter}"),
          _InfoRow("commitPerformed", data.rewardReport!.commitPerformed.toString()),
          const SizedBox(height: 4),
        ],
        if (data.feedbackEvent != null) ...[
          const Text(
            "Feedback Event:",
            style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.w600),
          ),
          _InfoRow("source", data.feedbackEvent!.source.name),
          if (data.feedbackEvent!.actionType != null)
            _InfoRow("actionType", data.feedbackEvent!.actionType!.name),
          _InfoRow(
            "deltas",
            "H:${data.feedbackEvent!.hungerDelta} D:${data.feedbackEvent!.dirtinessDelta} B:${data.feedbackEvent!.boredomDelta}",
          ),
          if (data.feedbackEvent!.hungerHitMin || data.feedbackEvent!.hungerHitMax)
            _InfoRow(
              "hungerHit",
              "${data.feedbackEvent!.hungerHitMin ? "min" : ""}${data.feedbackEvent!.hungerHitMax ? "max" : ""}",
              isWarning: true,
            ),
          if (data.feedbackEvent!.dirtinessHitMin || data.feedbackEvent!.dirtinessHitMax)
            _InfoRow(
              "dirtinessHit",
              "${data.feedbackEvent!.dirtinessHitMin ? "min" : ""}${data.feedbackEvent!.dirtinessHitMax ? "max" : ""}",
              isWarning: true,
            ),
          if (data.feedbackEvent!.boredomHitMin || data.feedbackEvent!.boredomHitMax)
            _InfoRow(
              "boredomHit",
              "${data.feedbackEvent!.boredomHitMin ? "min" : ""}${data.feedbackEvent!.boredomHitMax ? "max" : ""}",
              isWarning: true,
            ),
          if (data.feedbackEvent!.hungryBecameTrue || data.feedbackEvent!.hungryBecameFalse)
            _InfoRow(
              "hungryCross",
              "${data.feedbackEvent!.hungryBecameTrue ? "true" : ""}${data.feedbackEvent!.hungryBecameFalse ? "false" : ""}",
              isWarning: true,
            ),
          if (data.feedbackEvent!.dirtyBecameTrue || data.feedbackEvent!.dirtyBecameFalse)
            _InfoRow(
              "dirtyCross",
              "${data.feedbackEvent!.dirtyBecameTrue ? "true" : ""}${data.feedbackEvent!.dirtyBecameFalse ? "false" : ""}",
              isWarning: true,
            ),
          if (data.feedbackEvent!.boredBecameTrue || data.feedbackEvent!.boredBecameFalse)
            _InfoRow(
              "boredCross",
              "${data.feedbackEvent!.boredBecameTrue ? "true" : ""}${data.feedbackEvent!.boredBecameFalse ? "false" : ""}",
              isWarning: true,
            ),
          const SizedBox(height: 4),
        ],
        const Text(
          "Decay Rates:",
          style: TextStyle(color: Colors.purple, fontSize: 11, fontWeight: FontWeight.w600),
        ),
        _InfoRow("hungerPerHour", "${data.decay.hungerPerHour}"),
        _InfoRow("dirtinessPerHour", "${data.decay.dirtinessPerHour}"),
        _InfoRow("boredomPerHour", "${data.decay.boredomPerHour}"),
        const SizedBox(height: 4),
        const Text(
          "Thresholds:",
          style: TextStyle(color: Colors.cyan, fontSize: 11, fontWeight: FontWeight.w600),
        ),
        _InfoRow("isHungry", "${thresholds.isHungry}"),
        _InfoRow("isDirty", "${thresholds.isDirty}"),
        _InfoRow("isBored", "${thresholds.isBored}"),
        _InfoRow("hungerRenderStart", "${thresholds.hungerRenderStart}"),
        _InfoRow("dirtinessRenderStart", "${thresholds.dirtinessRenderStart}"),
        _InfoRow("boredomRenderStart", "${thresholds.boredomRenderStart}"),
        const SizedBox(height: 4),
        const Text(
          "States (raw):",
          style: TextStyle(color: Colors.lightGreen, fontSize: 11, fontWeight: FontWeight.w600),
        ),
        _InfoRow("hunger", "${data.hunger}"),
        _InfoRow("dirtiness", "${data.dirtiness}"),
        _InfoRow("boredom", "${data.boredom}"),
        const SizedBox(height: 4),
        const Text(
          "Wallet:",
          style: TextStyle(color: Colors.lime, fontSize: 11, fontWeight: FontWeight.w600),
        ),
        _InfoRow("softCurrency", "${data.wallet}"),
        const SizedBox(height: 4),
        const Text(
          "Resolved:",
          style: TextStyle(color: Colors.yellow, fontSize: 11, fontWeight: FontWeight.w600),
        ),
        _InfoRow(
          "isHungry",
          conditionService.isHungry(minimalStates, minimalConfig).toString(),
          isWarning: conditionService.isHungry(minimalStates, minimalConfig),
        ),
        _InfoRow(
          "isDirty",
          conditionService.isDirty(minimalStates, minimalConfig).toString(),
          isWarning: conditionService.isDirty(minimalStates, minimalConfig),
        ),
        _InfoRow(
          "isBored",
          conditionService.isBored(minimalStates, minimalConfig).toString(),
          isWarning: conditionService.isBored(minimalStates, minimalConfig),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isWarning;

  const _InfoRow(this.label, this.value, {this.isWarning = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 2),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text("$label:", style: const TextStyle(color: Colors.white70, fontSize: 10)),
          ),
          Text(
            value,
            style: TextStyle(
              color: isWarning ? Colors.orange : Colors.white,
              fontSize: 10,
              fontWeight: isWarning ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
