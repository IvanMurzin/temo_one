import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/game/model/action_report.dart";

/// Instant feedback overlay that appears after a care action is performed.
/// Shows animated text/icon for 1-2 seconds near the pet.
class ActionFeedbackOverlay extends StatefulWidget {
  const ActionFeedbackOverlay({super.key});

  @override
  State<ActionFeedbackOverlay> createState() => _ActionFeedbackOverlayState();
}

class _ActionFeedbackOverlayState extends State<ActionFeedbackOverlay> {
  ActionReport? _currentReport;
  ActionReport? _lastShownReport;
  Timer? _hideTimer;

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  void _handleReportChange(ActionReport? report) {
    if (report == null) {
      _hideFeedback();
      return;
    }

    // Only show if this is a new report (different from last shown)
    // Compare by nowUtc to detect new actions
    if (_lastShownReport?.nowUtc != report.nowUtc) {
      _lastShownReport = report;
      setState(() {
        _currentReport = report;
      });
      _scheduleHide();
    }
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _currentReport = null;
        });
      }
    });
  }

  void _hideFeedback() {
    _hideTimer?.cancel();
    setState(() {
      _currentReport = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<GameCubit, GameCubitState, ActionReport?>(
      selector: (state) {
        return state.maybeWhen(
          ready: (_, __, actionReport, ___, ____) => actionReport,
          orElse: () => null,
        );
      },
      builder: (context, report) {
        // Handle report changes - only if it's a new report we haven't shown yet
        if (report != null && report != _lastShownReport) {
          // Use post-frame callback to avoid setState during build
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _handleReportChange(report);
            }
          });
        }

        if (_currentReport == null) {
          return const SizedBox.shrink();
        }

        final feedback = _getFeedbackForAction(_currentReport!.actionType);

        return IgnorePointer(
          child: Align(
            alignment: const Alignment(0.0, -0.3), // Above pet center
            child: AnimatedOpacity(
              opacity: _currentReport != null ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: AnimatedScale(
                scale: _currentReport != null ? 1.0 : 0.8,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(feedback.emoji, style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 8),
                        Text(
                          feedback.text,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  _FeedbackData _getFeedbackForAction(CareActionType type) {
    switch (type) {
      case CareActionType.feed:
        return const _FeedbackData(emoji: "🍎", text: "Yum!");
      case CareActionType.clean:
        return const _FeedbackData(emoji: "🫧", text: "Sparkle!");
      case CareActionType.play:
        return const _FeedbackData(emoji: "⭐", text: "Yay!");
    }
  }
}

class _FeedbackData {
  final String emoji;
  final String text;

  const _FeedbackData({required this.emoji, required this.text});
}
