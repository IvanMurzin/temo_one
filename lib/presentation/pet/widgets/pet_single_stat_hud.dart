import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/core/utils/logger.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "package:temo_one/domain/pet/service/pet_condition_service.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";

/// Single-stat HUD variant showing one metric (Satiety, Cleanliness, or Fun).
/// Uses BlocSelector for minimal rebuild scope.
class PetSingleStatHud extends StatelessWidget {
  final StatType statType;

  const PetSingleStatHud({super.key, required this.statType});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<GameCubit, GameCubitState, _HudData?>(
      selector: (state) {
        return state.maybeWhen(
          ready: (gameState, _, __, ___, ____) {
            return _HudData(
              states: gameState.pet.states,
              thresholds: gameState.configSnapshot.thresholds,
            );
          },
          orElse: () => null,
        );
      },
      builder: (context, hudData) {
        if (hudData == null) return const SizedBox.shrink();

        return _SingleStatHudContent(
          statType: statType,
          states: hudData.states,
          thresholds: hudData.thresholds,
        );
      },
    );
  }
}

enum StatType { satiety, cleanliness, fun }

class _HudData {
  final PetStates states;
  final ThresholdsConfig thresholds;

  _HudData({required this.states, required this.thresholds});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _HudData &&
          runtimeType == other.runtimeType &&
          states == other.states &&
          thresholds == other.thresholds;

  @override
  int get hashCode => states.hashCode ^ thresholds.hashCode;
}

class _SingleStatHudContent extends StatelessWidget {
  final StatType statType;
  final PetStates states;
  final ThresholdsConfig thresholds;

  const _SingleStatHudContent({
    required this.statType,
    required this.states,
    required this.thresholds,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Calculate metric based on stat type
    int value;
    bool isWarning;
    IconData icon;
    String label;

    switch (statType) {
      case StatType.satiety:
        value = 100 - states.hunger;
        icon = Icons.restaurant_rounded;
        label = "SAT";
        break;
      case StatType.cleanliness:
        value = 100 - states.dirtiness;
        icon = Icons.cleaning_services_rounded;
        label = "CLEAN";
        break;
      case StatType.fun:
        value = 100 - states.boredom;
        icon = Icons.toys_rounded;
        label = "FUN";
        break;
    }

    // Check warning state via PetConditionService
    final conditionService = PetConditionService();
    final minimalConfig = GameConfig(
      decay: const DecayConfig(),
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

    switch (statType) {
      case StatType.satiety:
        isWarning = conditionService.isHungry(states, minimalConfig);
        break;
      case StatType.cleanliness:
        isWarning = conditionService.isDirty(states, minimalConfig);
        break;
      case StatType.fun:
        isWarning = conditionService.isBored(states, minimalConfig);
        break;
    }

    logger.d("[PetSingleStatHud] build: type=$statType, value=$value, isWarning=$isWarning");

    return SafeArea(
      child: Center(
        child: Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colorScheme.outline.withValues(alpha: 0.2), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: _MiniMeter(
            icon: icon,
            label: label,
            value: value,
            isWarning: isWarning,
            colorScheme: colorScheme,
          ),
        ),
      ),
    );
  }
}

class _MiniMeter extends StatefulWidget {
  final IconData icon;
  final String label;
  final int value;
  final bool isWarning;
  final ColorScheme colorScheme;

  const _MiniMeter({
    required this.icon,
    required this.label,
    required this.value,
    required this.isWarning,
    required this.colorScheme,
  });

  @override
  State<_MiniMeter> createState() => _MiniMeterState();
}

class _MiniMeterState extends State<_MiniMeter> with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late Animation<double> _progressAnimation;
  double _previousValue = 0.0;

  @override
  void initState() {
    super.initState();
    _previousValue = widget.value.toDouble();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _progressAnimation = Tween<double>(
      begin: _previousValue / 100.0,
      end: widget.value / 100.0,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic));
    _animationController.forward();
  }

  @override
  void didUpdateWidget(_MiniMeter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _previousValue = oldWidget.value.toDouble();
      _progressAnimation = Tween<double>(
        begin: _previousValue / 100.0,
        end: widget.value / 100.0,
      ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic));
      _animationController.reset();
      _animationController.forward();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progressColor = widget.isWarning ? widget.colorScheme.error : widget.colorScheme.primary;
    final borderColor = widget.isWarning
        ? widget.colorScheme.error.withValues(alpha: 0.6)
        : widget.colorScheme.outline.withValues(alpha: 0.3);

    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: widget.colorScheme.surface.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: widget.isWarning ? 1.5 : 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon + Label
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 14,
                color: widget.isWarning
                    ? widget.colorScheme.error
                    : widget.colorScheme.onSurface.withValues(alpha: 0.8),
              ),
              const SizedBox(width: 4),
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: widget.isWarning
                      ? widget.colorScheme.error
                      : widget.colorScheme.onSurface.withValues(alpha: 0.7),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // Progress bar
          AnimatedBuilder(
            animation: _progressAnimation,
            builder: (context, _) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Container(
                  height: 4,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: widget.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: _progressAnimation.value,
                    child: Container(
                      decoration: BoxDecoration(
                        color: progressColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 4),
          // Numeric value
          Text(
            "${widget.value}",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: widget.isWarning ? widget.colorScheme.error : widget.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
