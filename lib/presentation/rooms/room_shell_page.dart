import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:go_router/go_router.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/pet/reactions/pet_reaction_controller.dart";
import "package:temo_one/presentation/pet/widgets/pet_host.dart";
import "package:temo_one/presentation/pet/widgets/pet_single_stat_hud.dart";
import "package:temo_one/presentation/pet/widgets/pet_status_hud.dart";
import "package:temo_one/presentation/rooms/room_background_contract.dart";
import "package:temo_one/presentation/rooms/widgets/action_feedback_overlay.dart";

/// Wraps branch content with TickerMode to disable animations when branch is inactive.
/// Uses StatefulNavigationShell.currentIndex to determine if this branch is active.
class TickerModeBranchWrapper extends StatelessWidget {
  final Widget child;
  final int branchIndex;

  const TickerModeBranchWrapper({super.key, required this.child, required this.branchIndex});

  @override
  Widget build(BuildContext context) {
    // Find StatefulNavigationShell in ancestor tree to get currentIndex
    final shell = context.findAncestorWidgetOfExactType<StatefulNavigationShell>();
    final isActive = shell?.currentIndex == branchIndex;

    return TickerMode(enabled: isActive, child: child);
  }
}

class RoomShellPage extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const RoomShellPage({super.key, required this.navigationShell});

  @override
  State<RoomShellPage> createState() => _RoomShellPageState();
}

class _RoomShellPageState extends State<RoomShellPage> with WidgetsBindingObserver {
  Timer? _sessionTickTimer;
  bool _isAppResumed = true;
  DateTime? _lastResumeAppliedAt;
  final _petReactionController = PetReactionController();
  bool _didPrecache = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _startSessionTick();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_didPrecache && mounted) {
        _didPrecache = true;
        precacheAllRoomBackgrounds(context);
      }
    });
  }

  @override
  void dispose() {
    _stopSessionTick();
    _petReactionController.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _isAppResumed = true;
      _handleAppResumed();
      _startSessionTick();
    } else if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      _isAppResumed = false;
      _stopSessionTick();
    }
  }

  void _startSessionTick() {
    if (!_isAppResumed) return;
    if (_sessionTickTimer != null && _sessionTickTimer!.isActive) return;

    _sessionTickTimer = Timer.periodic(const Duration(seconds: 60), (_) {
      if (!mounted || !_isAppResumed) {
        _stopSessionTick();
        return;
      }
      context.read<GameCubit>().tickInSession();
    });
  }

  void _stopSessionTick() {
    _sessionTickTimer?.cancel();
    _sessionTickTimer = null;
  }

  void _handleAppResumed() {
    // Debounce: ignore if last apply was < 1 second ago
    final now = DateTime.now();
    if (_lastResumeAppliedAt != null) {
      final timeSinceLastApply = now.difference(_lastResumeAppliedAt!);
      if (timeSinceLastApply < const Duration(seconds: 1)) {
        return;
      }
    }

    _lastResumeAppliedAt = now;
    context.read<GameCubit>().onAppResumed();
  }

  Widget _buildRoomHud(int roomIndex) {
    switch (roomIndex) {
      case 0: // Main: full 3-metric HUD
        return const PetStatusHud();
      case 1: // Bathroom: Cleanliness only
        return const PetSingleStatHud(statType: StatType.cleanliness);
      case 2: // Kitchen: Satiety only
        return const PetSingleStatHud(statType: StatType.satiety);
      case 3: // Play: Fun only
        return const PetSingleStatHud(statType: StatType.fun);
      default:
        return const PetStatusHud();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final currentIndex = widget.navigationShell.currentIndex;

    return BlocListener<GameCubit, GameCubitState>(
      listenWhen: (prev, curr) {
        final p = prev.maybeWhen(
          ready: (_, __, ___, ____, feedbackEvent) => feedbackEvent,
          orElse: () => null,
        );
        final c = curr.maybeWhen(
          ready: (_, __, ___, ____, feedbackEvent) => feedbackEvent,
          orElse: () => null,
        );
        return c != null && c != p;
      },
      listener: (context, state) {
        final e = state.maybeWhen(
          ready: (_, __, ___, ____, feedbackEvent) => feedbackEvent,
          orElse: () => null,
        );
        if (e != null) {
          _petReactionController.play(e);
        }
      },
      child: Scaffold(
        body: Stack(
          clipBehavior: Clip.none,
          children: [
            // Room content
            widget.navigationShell,
            // Pet host (single instance, animated between rooms)
            // Wrap with TickerMode based on app lifecycle, not room index
            Positioned.fill(
              child: TickerMode(
                enabled: _isAppResumed,
                child: IgnorePointer(
                  child: PetHost(
                    currentRoomIndex: currentIndex,
                    reactionController: _petReactionController,
                  ),
                ),
              ),
            ),
            // Status HUD overlay (floating card, centered near top)
            // Positioned outside PetHost so it doesn't interfere with touch events
            // Room-specific HUD: Main (3 stats), Bathroom (Clean), Kitchen (Sat), Play (Fun)
            Positioned(top: 52, left: 0, right: 0, child: _buildRoomHud(currentIndex)),
            // Action feedback overlay (appears near pet after action)
            const ActionFeedbackOverlay(),
          ],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: widget.navigationShell.currentIndex,
            onTap: (index) {
              widget.navigationShell.goBranch(
                index,
                initialLocation: index == widget.navigationShell.currentIndex,
              );
            },
            type: BottomNavigationBarType.fixed,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            backgroundColor: colorScheme.surface,
            selectedItemColor: colorScheme.primary,
            unselectedItemColor: colorScheme.onSurface.withValues(alpha: 0.5),
            elevation: 0,
            selectedIconTheme: IconThemeData(color: colorScheme.primary, size: 28),
            unselectedIconTheme: IconThemeData(
              color: colorScheme.onSurface.withValues(alpha: 0.5),
              size: 24,
            ),
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: ""),
              BottomNavigationBarItem(icon: Icon(Icons.bathtub_rounded), label: ""),
              BottomNavigationBarItem(icon: Icon(Icons.kitchen_rounded), label: ""),
              BottomNavigationBarItem(icon: Icon(Icons.toys_rounded), label: ""),
            ],
          ),
        ),
      ),
    );
  }
}
