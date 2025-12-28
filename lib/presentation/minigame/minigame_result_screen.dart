import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/domain/minigame/entity/mini_game_outcome.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";

/// Result screen showing minigame outcome with reward preview and collect buttons.
/// Reward is only applied when user clicks "Collect" or "Collect more".
class MinigameResultScreen extends StatefulWidget {
  const MinigameResultScreen({
    super.key,
    required this.outcome,
  });

  final MiniGameOutcome outcome;

  @override
  State<MinigameResultScreen> createState() => _MinigameResultScreenState();
}

class _MinigameResultScreenState extends State<MinigameResultScreen> {
  int? _rewardPreview;
  bool _appliedOnce = false;

  @override
  void initState() {
    super.initState();
    // Preview reward without applying it
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<GameCubit>();
      final reward = cubit.previewMinigameReward(widget.outcome);
      if (mounted) {
        setState(() {
          _rewardPreview = reward;
        });
      }
    });
  }

  Future<void> _handleCollect(BuildContext context, {int multiplier = 1}) async {
    if (_appliedOnce) return;

    final cubit = context.read<GameCubit>();
    if (cubit.isMutating) return;

    setState(() {
      _appliedOnce = true;
    });

    await cubit.applyMinigameOutcome(widget.outcome);

    if (!mounted) return;

    // Navigate back to PlayRoom (pop result screen)
    Navigator.of(context, rootNavigator: true).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final cubit = context.watch<GameCubit>();
    final isDisabled = _appliedOnce || cubit.isMutating;
    final reward = _rewardPreview ?? 0;

    return Scaffold(
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset(
              "assets/images/minigame/catch_treates/mg_background.png",
              fit: BoxFit.cover,
              filterQuality: FilterQuality.low,
            ),
          ),
          // Content
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Result Card
                    Container(
                      padding: const EdgeInsets.all(32.0),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(24.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 16.0,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Title
                          Text(
                            "Result",
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 32.0),
                          // Stats
                          _StatItem(
                            label: "Score",
                            value: "${widget.outcome.score}",
                            colorScheme: colorScheme,
                          ),
                          const SizedBox(height: 16.0),
                          _StatItem(
                            label: "Duration",
                            value: "${widget.outcome.duration.inSeconds}s",
                            colorScheme: colorScheme,
                          ),
                          const SizedBox(height: 32.0),
                          // Reward (animated)
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: 1.0),
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOut,
                            builder: (context, scale, child) {
                              return Transform.scale(
                                scale: scale,
                                child: Opacity(
                                  opacity: scale,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24.0,
                                      vertical: 16.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: colorScheme.primaryContainer,
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.monetization_on_rounded,
                                          color: colorScheme.onPrimaryContainer,
                                          size: 28.0,
                                        ),
                                        const SizedBox(width: 12.0),
                                        Text(
                                          "Reward: +$reward",
                                          style: theme.textTheme.titleLarge?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: colorScheme.onPrimaryContainer,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32.0),
                    // Buttons
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isDisabled
                            ? null
                            : () => _handleCollect(context, multiplier: 1),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: const Text(
                          "Collect",
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: isDisabled
                            ? null
                            : () => _handleCollectMore(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: const Text(
                          "Collect more",
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleCollectMore(BuildContext context) async {
    // For now, same as Collect (multiplier x2 will be added later)
    await _handleCollect(context, multiplier: 1);
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
    required this.colorScheme,
  });

  final String label;
  final String value;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16.0,
            color: colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

