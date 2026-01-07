import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "package:temo_one/domain/pet/service/pet_condition_service.dart";
import "package:temo_one/presentation/debug/pet_cosmetics_debug_panel.dart";
import "package:temo_one/presentation/debug/pet_states_debug_panel.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/game/bloc/pet_feedback_event.dart";
import "package:temo_one/presentation/game/model/action_report.dart";
import "package:temo_one/presentation/game/model/progression_report.dart";
import "package:temo_one/presentation/game/model/reward_report.dart";
import "package:temo_one/presentation/game/model/store_report.dart";
import "package:temo_one/presentation/pet/preview/pet_cosmetics_preview_cubit.dart";
import "package:temo_one/presentation/pet/preview/pet_preview_cubit.dart";

/// Debug controls overlay showing small icons for debug actions.
/// Only visible in debug builds (kDebugMode) and on main room.
class DebugControlsOverlay extends StatefulWidget {
  const DebugControlsOverlay({super.key});

  @override
  State<DebugControlsOverlay> createState() => _DebugControlsOverlayState();
}

class _DebugControlsOverlayState extends State<DebugControlsOverlay> {
  PetPreviewCubit? _previewCubit;
  PetCosmeticsPreviewCubit? _cosmeticsCubit;
  bool _expanded = false;
  String? _activeSection; // null, "progression", "store", "states", "cosmetics"

  @override
  void dispose() {
    _previewCubit?.close();
    _cosmeticsCubit?.close();
    super.dispose();
  }

  void _initializePreviewCubits(PetStates initialStates, EquippedCosmetics initialCosmetics) {
    if (_previewCubit == null) {
      _previewCubit = PetPreviewCubit(initial: initialStates);
    }
    if (_cosmeticsCubit == null) {
      _cosmeticsCubit = PetCosmeticsPreviewCubit(initial: initialCosmetics);
    }
  }

  void _openStatesPanel(BuildContext context) {
    if (_previewCubit != null) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (sheetContext) =>
            BlocProvider.value(value: _previewCubit!, child: const PetStatesDebugPanel()),
      );
    }
  }

  void _openCosmeticsPanel(BuildContext context) {
    if (_cosmeticsCubit != null) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (sheetContext) =>
            BlocProvider.value(value: _cosmeticsCubit!, child: const PetCosmeticsDebugPanel()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) return const SizedBox.shrink();

    return BlocSelector<GameCubit, GameCubitState, _DebugControlsData?>(
      selector: (state) {
        return state.maybeMap(
          ready: (state) {
            final gameState = state.gameState;
            final pet = gameState.pet;
            _initializePreviewCubits(pet.states, pet.cosmetics);
            final states = gameState.pet.states;
            return _DebugControlsData(
              canOpenStates: _previewCubit != null,
              canOpenCosmetics: _cosmeticsCubit != null,
              report: state.lastProgressionReport,
              actionReport: state.lastActionReport,
              rewardReport: state.lastRewardReport,
              storeReport: state.lastStoreReport,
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

        final isProgressionActive = _activeSection == "progression";
        final isStoreActive = _activeSection == "store";
        final width = (isProgressionActive || isStoreActive) ? 480 : (_expanded ? 200 : 40);

        return Positioned(
          top: 8,
          left: 8,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(8),
            color: Colors.black.withValues(alpha: 0.85),
            child: InkWell(
              onTap: () {
                if (_expanded && _activeSection == null) {
                  setState(() => _expanded = false);
                } else if (!_expanded) {
                  setState(() => _expanded = true);
                }
              },
              borderRadius: BorderRadius.circular(8),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: width.toDouble(),
                padding: const EdgeInsets.all(8),
                child: isProgressionActive
                    ? _ProgressionContent(
                        data: data,
                        onClose: () => setState(() => _activeSection = null),
                      )
                    : isStoreActive
                    ? _StoreContent(
                        data: data,
                        onClose: () => setState(() => _activeSection = null),
                      )
                    : (_expanded
                          ? _ExpandedContent(
                              data: data,
                              onStatesTap: () => _openStatesPanel(context),
                              onCosmeticsTap: () => _openCosmeticsPanel(context),
                              onRegenerateTap: () => context.read<GameCubit>().regenerateForDebug(),
                              onProgressionTap: () =>
                                  setState(() => _activeSection = "progression"),
                              onStoreTap: () => setState(() => _activeSection = "store"),
                              onAddMoneyTap: () => context.read<GameCubit>().addDebugMoney(),
                            )
                          : const _CollapsedContent()),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DebugControlsData {
  final bool canOpenStates;
  final bool canOpenCosmetics;
  final ProgressionReport? report;
  final ActionReport? actionReport;
  final RewardReport? rewardReport;
  final StoreReport? storeReport;
  final PetFeedbackEvent? feedbackEvent;
  final int hunger;
  final int dirtiness;
  final int boredom;
  final ThresholdsConfig thresholds;
  final DecayConfig decay;
  final int wallet;

  _DebugControlsData({
    required this.canOpenStates,
    required this.canOpenCosmetics,
    required this.report,
    required this.actionReport,
    required this.rewardReport,
    required this.storeReport,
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
      children: [Icon(Icons.settings, color: Colors.orange, size: 20)],
    );
  }
}

class _ExpandedContent extends StatelessWidget {
  const _ExpandedContent({
    required this.data,
    required this.onStatesTap,
    required this.onCosmeticsTap,
    required this.onRegenerateTap,
    required this.onProgressionTap,
    required this.onStoreTap,
    required this.onAddMoneyTap,
  });

  final _DebugControlsData data;
  final VoidCallback onStatesTap;
  final VoidCallback onCosmeticsTap;
  final VoidCallback onRegenerateTap;
  final VoidCallback onProgressionTap;
  final VoidCallback onStoreTap;
  final VoidCallback onAddMoneyTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.settings, color: Colors.orange, size: 16),
            SizedBox(width: 4),
            Text(
              "Debug",
              style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _DebugButton(
          icon: Icons.tune,
          label: "States",
          onTap: data.canOpenStates ? onStatesTap : null,
        ),
        const SizedBox(height: 4),
        _DebugButton(
          icon: Icons.checkroom,
          label: "Accessories",
          onTap: data.canOpenCosmetics ? onCosmeticsTap : null,
        ),
        const SizedBox(height: 4),
        _DebugButton(icon: Icons.casino, label: "Regenerate", onTap: onRegenerateTap),
        const SizedBox(height: 4),
        _DebugButton(icon: Icons.bug_report, label: "Progression", onTap: onProgressionTap),
        const SizedBox(height: 4),
        _DebugButton(icon: Icons.shopping_bag_rounded, label: "Store", onTap: onStoreTap),
        const SizedBox(height: 4),
        _DebugButton(icon: Icons.attach_money, label: "+100 Coins", onTap: onAddMoneyTap),
      ],
    );
  }
}

class _DebugButton extends StatelessWidget {
  const _DebugButton({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: onTap != null ? Colors.white : Colors.grey),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(color: onTap != null ? Colors.white : Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressionContent extends StatelessWidget {
  const _ProgressionContent({required this.data, required this.onClose});

  final _DebugControlsData data;
  final VoidCallback onClose;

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

    // Create minimal PetStates for condition service
    final minimalStates = PetStates(
      hunger: data.hunger,
      dirtiness: data.dirtiness,
      boredom: data.boredom,
    );

    // Create minimal GameConfig for condition service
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

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.bug_report, color: Colors.orange, size: 16),
                  SizedBox(width: 4),
                  Text(
                    "Progression Debug",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 18),
                onPressed: onClose,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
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
      ),
    );
  }
}

class _StoreContent extends StatelessWidget {
  const _StoreContent({required this.data, required this.onClose});

  final _DebugControlsData data;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.shopping_bag_rounded, color: Colors.orange, size: 16),
            const SizedBox(width: 4),
            const Text(
              "Store",
              style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.close, size: 16, color: Colors.white70),
              onPressed: onClose,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (data.storeReport != null) ...[
          const Text(
            "Last Store Operation:",
            style: TextStyle(color: Colors.orange, fontSize: 11, fontWeight: FontWeight.w600),
          ),
          _InfoRow("operation", data.storeReport!.operation),
          _InfoRow("itemId", data.storeReport!.itemId),
          _InfoRow("slot", data.storeReport!.slot.name),
          _InfoRow("walletBefore", "${data.storeReport!.walletBefore}"),
          _InfoRow("walletAfter", "${data.storeReport!.walletAfter}"),
          _InfoRow(
            "walletDelta",
            "${data.storeReport!.walletAfter - data.storeReport!.walletBefore}",
          ),
          _InfoRow(
            "success",
            data.storeReport!.success.toString(),
            isWarning: !data.storeReport!.success,
          ),
          if (data.storeReport!.errorMessage != null)
            _InfoRow("error", data.storeReport!.errorMessage!, isWarning: true),
        ] else
          const Text(
            "No store operations yet",
            style: TextStyle(color: Colors.white70, fontSize: 10),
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
            width: 120,
            child: Text("$label:", style: const TextStyle(color: Colors.white70, fontSize: 10)),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: isWarning ? Colors.orange : Colors.white,
                fontSize: 10,
                fontWeight: isWarning ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
