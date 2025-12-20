import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/core/di/injection.dart";
import "package:temo_one/presentation/pet/bloc/pet_cubit.dart";
import "package:temo_one/presentation/pet/bloc/pet_state.dart";
import "package:temo_one/presentation/pet/preview/pet_preview_cubit.dart";
import "package:temo_one/presentation/pet/preview/pet_state_badges.dart";
import "package:temo_one/presentation/pet/preview/pet_state_scene_overlay.dart";
import "package:temo_one/presentation/pet/preview/pet_states_debug_panel.dart";
import "package:temo_one/presentation/pet/widget/pet_canvas.dart";

class PetPage extends StatelessWidget {
  const PetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => getIt<PetCubit>()..load(), child: const _PetView());
  }
}

class _PetView extends StatefulWidget {
  const _PetView();

  @override
  State<_PetView> createState() => _PetViewState();
}

class _PetViewState extends State<_PetView> {
  PetPreviewCubit? _previewCubit;

  @override
  void dispose() {
    _previewCubit?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PetCubit, PetState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Pet"),
            actions: [
              if (kDebugMode)
                IconButton(
                  tooltip: "Preview States",
                  onPressed: _previewCubit != null
                      ? () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (sheetContext) => BlocProvider.value(
                              value: _previewCubit!,
                              child: const PetStatesDebugPanel(),
                            ),
                          );
                        }
                      : null,
                  icon: const Icon(Icons.tune),
                ),
              IconButton(
                tooltip: "Regenerate (debug)",
                onPressed: () => context.read<PetCubit>().regenerateForDebug(),
                icon: const Icon(Icons.casino),
              ),
            ],
          ),
          body: state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (message) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text(message, textAlign: TextAlign.center),
            ),
            ready: (pet) {
              if (_previewCubit == null) {
                _previewCubit = PetPreviewCubit(initial: pet.states);
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) setState(() {});
                });
              }
              return BlocProvider.value(
                value: _previewCubit!,
                child: BlocBuilder<PetPreviewCubit, PetPreviewState>(
                  builder: (context, preview) {
                    final petForRender = preview.enabled
                        ? pet.copyWith(states: preview.states)
                        : pet;

                    return Stack(
                      children: [
                        // сценический оверлей (атмосфера состояний)
                        Positioned.fill(
                          child: PetStateSceneOverlay(
                            states: preview.enabled ? preview.states : pet.states,
                            enabled: true,
                          ),
                        ),

                        // основной экран
                        Positioned.fill(
                          child: Center(child: PetCanvas(pet: petForRender)),
                        ),

                        // бейджи/эффекты состояний
                        Positioned.fill(
                          child: PetStateBadges(
                            states: preview.enabled ? preview.states : pet.states,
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
