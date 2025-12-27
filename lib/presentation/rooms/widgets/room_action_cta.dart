import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/game/model/action_report.dart";

/// Room-specific action CTA button (Feed/Clean/Play).
/// Disabled while mutation is in progress.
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
              padding: const EdgeInsets.only(bottom: 16, left: 24, right: 24),
              child: ElevatedButton.icon(
                onPressed: data.canPerform
                    ? () {
                        context.read<GameCubit>().performCareAction(type);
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
}

class _CtaData {
  final bool canPerform;
  final ActionReport? lastActionReport;

  _CtaData({required this.canPerform, required this.lastActionReport});
}
