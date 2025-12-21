import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/pet/preview/pet_preview_cubit.dart";

class PetStatesDebugPanel extends StatelessWidget {
  const PetStatesDebugPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PetPreviewCubit, PetPreviewState>(
      builder: (context, st) {
        final c = context.read<PetPreviewCubit>();

        Widget slider(String title, int value, ValueChanged<double> onChanged) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("$title: $value", style: const TextStyle(fontWeight: FontWeight.w600)),
              Slider(
                min: 0,
                max: 100,
                divisions: 100,
                value: value.toDouble().clamp(0, 100),
                onChanged: st.enabled ? onChanged : null,
              ),
            ],
          );
        }

        return Material(
          elevation: 8,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Text(
                      "Preview States",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                    const Spacer(),
                    Switch(value: st.enabled, onChanged: (v) => c.setEnabled(v)),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton(onPressed: c.presetClean, child: const Text("Clean")),
                    OutlinedButton(onPressed: c.presetHungry, child: const Text("Hungry")),
                    OutlinedButton(onPressed: c.presetDirty, child: const Text("Dirty")),
                    OutlinedButton(onPressed: c.presetBored, child: const Text("Bored")),
                    OutlinedButton(onPressed: c.presetAllBad, child: const Text("All bad")),
                  ],
                ),
                const SizedBox(height: 12),
                slider("Hunger", st.states.hunger, c.setHunger),
                slider("Dirtiness", st.states.dirtiness, c.setDirtiness),
                slider("Boredom", st.states.boredom, c.setBoredom),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: st.enabled
                      ? () {
                          context.read<GameCubit>().applyStates(st.states);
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
  }
}
