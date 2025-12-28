import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/core/di/injection.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";

class PetPage extends StatelessWidget {
  const PetPage({super.key});

  @override
  Widget build(BuildContext context) {
    try {
      BlocProvider.of<GameCubit>(context, listen: false);
      return const _PetView();
    } catch (_) {
      return BlocProvider(create: (_) => getIt<GameCubit>()..load(), child: const _PetView());
    }
  }
}

class _PetView extends StatefulWidget {
  const _PetView();

  @override
  State<_PetView> createState() => _PetViewState();
}

class _PetViewState extends State<_PetView> {

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameCubitState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (message) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text(message, textAlign: TextAlign.center),
            ),
            ready: (gameState, _, __, ___, ____) {
              return const SizedBox.shrink();
            },
          ),
        );
      },
    );
  }
}
