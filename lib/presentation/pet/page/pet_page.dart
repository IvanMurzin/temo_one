import "dart:async";

import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/core/di/injection.dart";
import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "package:temo_one/presentation/debug/pet_cosmetics_debug_panel.dart";
import "package:temo_one/presentation/debug/pet_states_debug_panel.dart";
import "package:temo_one/presentation/debug/progression_debug_overlay.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/pet/preview/pet_cosmetics_preview_cubit.dart";
import "package:temo_one/presentation/pet/preview/pet_preview_cubit.dart";
import "package:temo_one/presentation/pet/preview/pet_state_badges.dart";
import "package:temo_one/presentation/pet/preview/pet_state_scene_overlay.dart";
import "package:temo_one/presentation/pet/widget/pet_canvas.dart";
import "package:temo_one/presentation/pet/widgets/pet_status_hud.dart";

class PetPage extends StatelessWidget {
  const PetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => getIt<GameCubit>()..load(), child: const _PetView());
  }
}

class _PetView extends StatefulWidget {
  const _PetView();

  @override
  State<_PetView> createState() => _PetViewState();
}

class _PetViewState extends State<_PetView> with WidgetsBindingObserver {
  PetPreviewCubit? _previewCubit;
  PetCosmeticsPreviewCubit? _cosmeticsCubit;
  DateTime? _lastResumeAppliedAt;
  Timer? _sessionTickTimer;
  bool _isAppResumed = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _startSessionTick();
  }

  @override
  void dispose() {
    _stopSessionTick();
    WidgetsBinding.instance.removeObserver(this);
    _previewCubit?.close();
    _cosmeticsCubit?.close();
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

  void _initializePreviewCubits(PetStates initialStates, EquippedCosmetics initialCosmetics) {
    if (_previewCubit == null) {
      _previewCubit = PetPreviewCubit(initial: initialStates);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    }
    if (_cosmeticsCubit == null) {
      _cosmeticsCubit = PetCosmeticsPreviewCubit(initial: initialCosmetics);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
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
    return BlocBuilder<GameCubit, GameCubitState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Pet"),
            actions: [
              if (kDebugMode) ...[
                IconButton(
                  tooltip: "Preview States",
                  onPressed: _previewCubit != null ? () => _openStatesPanel(context) : null,
                  icon: const Icon(Icons.tune),
                ),
                IconButton(
                  tooltip: "Preview Accessories",
                  onPressed: _cosmeticsCubit != null ? () => _openCosmeticsPanel(context) : null,
                  icon: const Icon(Icons.checkroom),
                ),
                IconButton(
                  tooltip: "Regenerate (debug)",
                  onPressed: () => context.read<GameCubit>().regenerateForDebug(),
                  icon: const Icon(Icons.casino),
                ),
              ],
            ],
          ),
          body: state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (message) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text(message, textAlign: TextAlign.center),
            ),
            ready: (gameState, _) {
              final pet = gameState.pet;
              _initializePreviewCubits(pet.states, pet.cosmetics);
              return MultiBlocProvider(
                providers: [
                  BlocProvider.value(value: _previewCubit!),
                  BlocProvider.value(value: _cosmeticsCubit!),
                ],
                child: Builder(
                  builder: (context) {
                    final preview = context.watch<PetPreviewCubit>().state;
                    final cosmeticsPreview = context.watch<PetCosmeticsPreviewCubit>().state;

                    final petForRender = pet.copyWith(
                      states: preview.enabled ? preview.states : pet.states,
                      cosmetics: cosmeticsPreview.enabled
                          ? cosmeticsPreview.cosmetics
                          : pet.cosmetics,
                    );

                    return Stack(
                      children: [
                        // Scene overlay (state atmosphere)
                        Positioned.fill(
                          child: PetStateSceneOverlay(
                            states: preview.enabled ? preview.states : pet.states,
                            config: gameState.configSnapshot,
                            enabled: true,
                          ),
                        ),

                        // Main canvas
                        Positioned.fill(
                          child: Center(
                            child: PetCanvas(pet: petForRender, config: gameState.configSnapshot),
                          ),
                        ),

                        // State badges/effects
                        Positioned.fill(
                          child: PetStateBadges(
                            states: preview.enabled ? preview.states : pet.states,
                            config: gameState.configSnapshot,
                            enabled: true,
                          ),
                        ),

                        // Status HUD (floating card, centered near top)
                        const Positioned(top: 0, left: 0, right: 0, child: PetStatusHud()),

                        // Debug overlay (bottom-right, debug only)
                        if (kDebugMode) const ProgressionDebugOverlay(),
                      ],
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
