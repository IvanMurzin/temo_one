import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/core/utils/logger.dart";
import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/domain/minigame/entity/mini_game_outcome.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/game/model/action_report.dart";
import "package:temo_one/presentation/minigame/mini_game_page.dart";
import "package:temo_one/presentation/minigame/minigame_result_screen.dart";

/// Room-specific action CTA button (Feed/Clean/Play).
/// Disabled while mutation is in progress.
/// For Play action, launches minigame instead of regular care action.
class RoomActionCta extends StatelessWidget {
  final CareActionType type;
  final String label;
  final IconData icon;
  final String? subtitle;

  const RoomActionCta({
    super.key,
    required this.type,
    required this.label,
    required this.icon,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<GameCubit, GameCubitState, _CtaData>(
      selector: (state) {
        final cubit = context.read<GameCubit>();
        final canPerform = cubit.canPerformCareAction(type);
        final lastActionReport = state.maybeWhen(
          ready: (_, __, actionReport, ___, ____) => actionReport,
          orElse: () => null,
        );
        return _CtaData(canPerform: canPerform, lastActionReport: lastActionReport);
      },
      builder: (context, data) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;

        return SafeArea(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 128, left: 24, right: 24),
              child: ElevatedButton.icon(
                onPressed: data.canPerform
                    ? () {
                        if (type == CareActionType.play) {
                          _launchMinigame(context);
                        } else {
                          context.read<GameCubit>().performCareAction(type);
                        }
                      }
                    : null,
                icon: Icon(icon, size: 24),
                label: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 12,
                          color: colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                  ],
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  minimumSize: const Size(200, 64),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  disabledBackgroundColor: colorScheme.surfaceContainerHighest,
                  disabledForegroundColor: colorScheme.onSurface.withValues(alpha: 0.38),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _launchMinigame(BuildContext context) async {
    // Navigate to minigame using rootNavigator (above shell)
    final outcome = await Navigator.of(
      context,
      rootNavigator: true,
    ).push<MiniGameOutcome>(MaterialPageRoute(builder: (_) => const MiniGamePage()));

    // Guard: return if outcome is null (should not happen, but safety first)
    if (outcome == null) {
      logger.d("RoomActionCta: minigame outcome is null, returning");
      return;
    }

    // Log outcome for debugging
    logger.d(
      "RoomActionCta: minigame completed\n"
      "  score: ${outcome.score}\n"
      "  completed: ${outcome.completed}\n"
      "  duration: ${outcome.duration.inSeconds}s\n"
      "  collected: ${outcome.collected}",
    );

    // Navigate to result screen (check context is still mounted)
    if (!context.mounted) return;
    await Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute(builder: (_) => MinigameResultScreen(outcome: outcome)));
  }
}

class _CtaData {
  final bool canPerform;
  final ActionReport? lastActionReport;

  _CtaData({required this.canPerform, required this.lastActionReport});
}
