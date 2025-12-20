import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/core/di/injection.dart";
import "package:temo_one/presentation/pet/bloc/pet_cubit.dart";
import "package:temo_one/presentation/pet/bloc/pet_state.dart";
import "package:temo_one/presentation/pet/widget/pet_canvas.dart";

class PetPage extends StatelessWidget {
  const PetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => getIt<PetCubit>()..load(), child: const _PetView());
  }
}

class _PetView extends StatelessWidget {
  const _PetView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pet"),
        actions: [
          IconButton(
            tooltip: "Regenerate (debug)",
            onPressed: () => context.read<PetCubit>().regenerateForDebug(),
            icon: const Icon(Icons.casino),
          ),
        ],
      ),
      body: Center(
        child: BlocBuilder<PetCubit, PetState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => const CircularProgressIndicator(),
              error: (message) => Padding(
                padding: const EdgeInsets.all(16),
                child: Text(message, textAlign: TextAlign.center),
              ),
              ready: (pet) => PetCanvas(pet: pet),
            );
          },
        ),
      ),
    );
  }
}
