import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/pet/preview/pet_cosmetics_preview_cubit.dart";

class PetCosmeticsDebugPanel extends StatelessWidget {
  const PetCosmeticsDebugPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameCubitState>(
      builder: (context, gameState) {
        return gameState.maybeMap(
          ready: (state) {
            final config = state.gameState.configSnapshot;
            final shopItems = config.shop.items;

            return BlocBuilder<PetCosmeticsPreviewCubit, PetCosmeticsPreviewState>(
              builder: (context, st) {
                final c = context.read<PetCosmeticsPreviewCubit>();

                final headOptions = [
                  const DropdownMenuItem<String?>(value: null, child: Text("None")),
                  ...shopItems
                      .where((item) => item.slot == "head")
                      .map((item) => DropdownMenuItem<String?>(value: item.accessoryKey, child: Text(item.accessoryKey))),
                ];

                final faceOptions = [
                  const DropdownMenuItem<String?>(value: null, child: Text("None")),
                  ...shopItems
                      .where((item) => item.slot == "face")
                      .map((item) => DropdownMenuItem<String?>(value: item.accessoryKey, child: Text(item.accessoryKey))),
                ];

                final pawsOptions = [
                  const DropdownMenuItem<String?>(value: null, child: Text("None")),
                  ...shopItems
                      .where((item) => item.slot == "paws")
                      .map((item) => DropdownMenuItem<String?>(value: item.accessoryKey, child: Text(item.accessoryKey))),
                ];

        return Material(
          elevation: 10,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Text(
                      "Accessories",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                    const Spacer(),
                    Switch(value: st.enabled, onChanged: c.setEnabled),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text("Head:", style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButton<String?>(
                        isExpanded: true,
                        value: st.cosmetics.head?.value,
                        items: headOptions,
                        onChanged: st.enabled ? c.setHead : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Text("Face:", style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButton<String?>(
                        isExpanded: true,
                        value: st.cosmetics.face?.value,
                        items: faceOptions,
                        onChanged: st.enabled ? c.setFace : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Text("Paws:", style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButton<String?>(
                        isExpanded: true,
                        value: st.cosmetics.paws?.value,
                        items: pawsOptions,
                        onChanged: st.enabled ? c.setPaws : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: st.enabled
                      ? () {
                          context.read<GameCubit>().applyCosmetics(st.cosmetics);
                          Navigator.of(context).pop();
                        }
                      : null,
                  child: const Text("Apply to Pet"),
                ),
              ],
            ),
          ),
        );
              },
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
