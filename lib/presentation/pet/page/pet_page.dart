import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/core/di/injection.dart";
import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/debug/pet_cosmetics_debug_panel.dart";
import "package:temo_one/presentation/debug/pet_states_debug_panel.dart";
import "package:temo_one/presentation/pet/preview/pet_cosmetics_preview_cubit.dart";
import "package:temo_one/presentation/pet/preview/pet_preview_cubit.dart";
import "package:temo_one/presentation/pet/preview/pet_state_badges.dart";
import "package:temo_one/presentation/pet/preview/pet_state_scene_overlay.dart";
import "package:temo_one/presentation/pet/widget/pet_canvas.dart";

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

class _PetViewState extends State<_PetView> {
  PetPreviewCubit? _previewCubit;
  PetCosmeticsPreviewCubit? _cosmeticsCubit;

  @override
  void dispose() {
    _previewCubit?.close();
    _cosmeticsCubit?.close();
    super.dispose();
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
            ready: (gameState) {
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
