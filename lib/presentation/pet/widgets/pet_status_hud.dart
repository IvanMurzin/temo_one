import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/core/utils/logger.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "package:temo_one/domain/pet/service/pet_condition_service.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";

/// Polished floating card HUD showing 3 core care metrics with minimal rebuild scope.
/// Uses BlocSelector to only rebuild when pet states or config thresholds change.
class PetStatusHud extends StatelessWidget {
  const PetStatusHud({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<GameCubit, GameCubitState, _HudData?>(
      selector: (state) {
        return state.maybeWhen(
          ready: (gameState, _) {
            if (kDebugMode) {
              logger.d("gameState: ${gameState.pet.states}");
            }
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

        return _StatusHudContent(states: hudData.states, thresholds: hudData.thresholds);
      },
    );
  }
}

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

class _StatusHudContent extends StatelessWidget {
  final PetStates states;
  final ThresholdsConfig thresholds;

  const _StatusHudContent({required this.states, required this.thresholds});

  @override
  Widget build(BuildContext context) {
    if (kDebugMode) {
      logger.d(
        "[PetStatusHud] build: hunger=${states.hunger}, dirtiness=${states.dirtiness}, sleepiness=${states.sleepiness}",
      );
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Calculate positive metrics (0-100, where 100 = best)
    final satiety = 100 - states.hunger;
    final cleanliness = 100 - states.dirtiness;
    final alertness = 100 - states.sleepiness;

    // Check warning states via PetConditionService
    final conditionService = PetConditionService();
    final minimalConfig = GameConfig(
      decay: const DecayConfig(),
      thresholds: thresholds,
      limits: const LimitsConfig(),
      rewards: const RewardsConfig(),
      shop: const ShopConfig(),
    );
    final isHungryWarning = conditionService.isHungry(states, minimalConfig);
    final isDirtyWarning = conditionService.isDirty(states, minimalConfig);
    final isSleepyWarning = conditionService.isSleepy(states, minimalConfig);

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
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _MiniMeter(
                icon: Icons.restaurant_rounded,
                label: "SAT",
                value: satiety,
                isWarning: isHungryWarning,
                colorScheme: colorScheme,
              ),
              const SizedBox(width: 12),
              _MiniMeter(
                icon: Icons.cleaning_services_rounded,
                label: "CLEAN",
                value: cleanliness,
                isWarning: isDirtyWarning,
                colorScheme: colorScheme,
              ),
              const SizedBox(width: 12),
              _MiniMeter(
                icon: Icons.wb_sunny_rounded,
                label: "ALERT",
                value: alertness,
                isWarning: isSleepyWarning,
                colorScheme: colorScheme,
              ),
            ],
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
  late final Animation<double> _progressAnimation;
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
