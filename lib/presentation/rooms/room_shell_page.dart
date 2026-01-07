import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:go_router/go_router.dart";
import "package:temo_one/presentation/debug/debug_controls_overlay.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/pet/reactions/pet_reaction_controller.dart";
import "package:temo_one/presentation/pet/widgets/pet_host.dart";
import "package:temo_one/presentation/pet/widgets/pet_single_stat_hud.dart";
import "package:temo_one/presentation/pet/widgets/pet_status_hud.dart";
import "package:temo_one/presentation/rooms/room_background_contract.dart";
import "package:temo_one/presentation/rooms/widgets/action_feedback_overlay.dart";
import "package:temo_one/presentation/ui/game_bottom_bar.dart";
import "package:temo_one/presentation/ui/game_top_bar.dart";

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
        _precacheAccessories(context);
      }
    });
  }

  Future<void> _precacheAccessories(BuildContext context) async {
    final state = context.read<GameCubit>().state;
    final readyState = state.maybeMap(
      ready: (s) => s,
      orElse: () => null,
    );
    if (readyState == null) return;

    final items = readyState.gameState.configSnapshot.shop.items;
    for (final item in items) {
      final assetPath = item.assetPath;
      if (assetPath != null && assetPath.isNotEmpty) {
        await precacheImage(AssetImage(assetPath), context);
      }
    }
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
    final currentIndex = widget.navigationShell.currentIndex;

    return BlocListener<GameCubit, GameCubitState>(
      listenWhen: (prev, curr) {
        final p = prev.maybeMap(ready: (state) => state.lastPetFeedbackEvent, orElse: () => null);
        final c = curr.maybeMap(ready: (state) => state.lastPetFeedbackEvent, orElse: () => null);
        return c != null && c != p;
      },
      listener: (context, state) {
        final e = state.maybeMap(ready: (state) => state.lastPetFeedbackEvent, orElse: () => null);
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
            // Game top bar (room name + wallet)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: GameTopBar(currentRoomIndex: currentIndex),
            ),
            // Status HUD overlay (floating card, centered near top)
            // Positioned outside PetHost so it doesn't interfere with touch events
            // Room-specific HUD: Main (3 stats), Bathroom (Clean), Kitchen (Sat), Play (Fun)
            Positioned(top: 76, left: 0, right: 0, child: _buildRoomHud(currentIndex)),
            // Action feedback overlay (appears near pet after action)
            const ActionFeedbackOverlay(),
            // Debug controls overlay (top-left, main room only, debug only)
            if (currentIndex == 0) const DebugControlsOverlay(),
            // Game bottom bar (navigation)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: GameBottomBar(
                currentIndex: currentIndex,
                onTap: (index) {
                  widget.navigationShell.goBranch(
                    index,
                    initialLocation: index == widget.navigationShell.currentIndex,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
