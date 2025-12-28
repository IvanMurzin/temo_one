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
        return state.maybeMap(
          ready: (state) {
            final gameState = state.gameState;
            logger.d("gameState: ${gameState.pet.states}");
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
    logger.d(
      "[PetStatusHud] build: hunger=${states.hunger}, dirtiness=${states.dirtiness}, boredom=${states.boredom}",
    );

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Calculate positive metrics (0-100, where 100 = best)
    final satiety = 100 - states.hunger;
    final cleanliness = 100 - states.dirtiness;
    final fun = 100 - states.boredom;

    // Check warning states via PetConditionService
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
    final isHungryWarning = conditionService.isHungry(states, minimalConfig);
    final isDirtyWarning = conditionService.isDirty(states, minimalConfig);
    final isBoredWarning = conditionService.isBored(states, minimalConfig);

    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _CircularStat(
                icon: Icons.restaurant_rounded,
                value: satiety,
                isWarning: isHungryWarning,
                colorScheme: colorScheme,
              ),
              const SizedBox(width: 16),
              _CircularStat(
                icon: Icons.cleaning_services_rounded,
                value: cleanliness,
                isWarning: isDirtyWarning,
                colorScheme: colorScheme,
              ),
              const SizedBox(width: 16),
              _CircularStat(
                icon: Icons.toys_rounded,
                value: fun,
                isWarning: isBoredWarning,
                colorScheme: colorScheme,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircularStat extends StatefulWidget {
  final IconData icon;
  final int value;
  final bool isWarning;
  final ColorScheme colorScheme;

  const _CircularStat({
    required this.icon,
    required this.value,
    required this.isWarning,
    required this.colorScheme,
  });

  @override
  State<_CircularStat> createState() => _CircularStatState();
}

class _CircularStatState extends State<_CircularStat> with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late Animation<double> _progressAnimation;
  double _previousValue = 0.0;

  @override
  void initState() {
    super.initState();
    _previousValue = widget.value.toDouble();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    // Start immediately at current value (no animation on first render)
    _progressAnimation = Tween<double>(
      begin: widget.value / 100.0,
      end: widget.value / 100.0,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic));
    _animationController.value = 1.0; // Set to end immediately
  }

  @override
  void didUpdateWidget(_CircularStat oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      // Use oldWidget.value, not animated value, to ensure correct starting point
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
    final size = 72.0;
    final strokeWidth = 6.0;
    // Always use widget.value directly for progress calculation, not animated value
    // Animation is only for smooth transitions, but display should reflect actual value
    final progress = widget.value / 100.0;

    // Solid color based on warning state
    final progressColor = widget.isWarning ? widget.colorScheme.error : widget.colorScheme.primary;

    // Background gradient (subtle)
    final bgGradientColors = [
      widget.colorScheme.surfaceContainerHighest.withValues(alpha: 0.15),
      widget.colorScheme.surfaceContainerHighest.withValues(alpha: 0.05),
    ];

    return AnimatedBuilder(
      animation: _progressAnimation,
      builder: (context, _) {
        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background circle with gradient
              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: bgGradientColors),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
              // Progress circle (solid color, transparent background)
              SizedBox(
                width: size,
                height: size,
                child: CustomPaint(
                  painter: _CircularProgressPainter(
                    progress: progress,
                    color: progressColor,
                    strokeWidth: strokeWidth,
                  ),
                ),
              ),
              // Icon and value
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    widget.icon,
                    size: 24,
                    color: widget.isWarning ? widget.colorScheme.error : widget.colorScheme.primary,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "${widget.value}",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: widget.isWarning
                          ? widget.colorScheme.error
                          : widget.colorScheme.onSurface.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double strokeWidth;

  _CircularProgressPainter({
    required this.progress,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    if (progress <= 0) return;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final startAngle = -90 * (3.14159 / 180);
    final sweepAngle = 360 * progress * (3.14159 / 180);

    canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
  }

  @override
  bool shouldRepaint(_CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
