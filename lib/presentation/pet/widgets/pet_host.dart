import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/pet/widget/pet_canvas.dart";
import "package:temo_one/presentation/pet/widget/pet_state_badges.dart";

/// Compact view model for badges rendering.
/// Contains only the data needed for PetStateBadges to avoid unnecessary rebuilds.
class _BadgesVm {
  final int hunger;
  final int dirtiness;
  final int boredom;
  final ThresholdsConfig thresholds;

  const _BadgesVm({
    required this.hunger,
    required this.dirtiness,
    required this.boredom,
    required this.thresholds,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _BadgesVm &&
          runtimeType == other.runtimeType &&
          hunger == other.hunger &&
          dirtiness == other.dirtiness &&
          boredom == other.boredom &&
          thresholds == other.thresholds;

  @override
  int get hashCode => Object.hash(hunger, dirtiness, boredom, thresholds);
}

/// Hosts a single PetCanvas instance and animates its position/scale between rooms.
class PetHost extends StatelessWidget {
  final int currentRoomIndex;

  const PetHost({super.key, required this.currentRoomIndex});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameCubitState>(
      builder: (context, state) {
        return state.maybeWhen(
          ready: (gameState, _, __) {
            final pet = gameState.pet;

            // Position and scale based on room
            final alignment = _getAlignmentForRoom(currentRoomIndex);
            final scale = _getScaleForRoom(currentRoomIndex);

            // PetCanvas is stable child - doesn't rebuild when badges data changes
            final petCanvas = PetCanvas(
              pet: pet,
              config: gameState.configSnapshot,
              animationsEnabled: true, // Always enabled - pause only on app background
            );

            return LayoutBuilder(
              builder: (context, constraints) {
                // Calculate position based on alignment and screen size
                final screenWidth = constraints.maxWidth;
                final screenHeight = constraints.maxHeight;
                final petSize = 280.0 * scale;
                final halfPetWidth = petSize / 2;
                final halfPetHeight = petSize / 2;

                // Convert Alignment to pixel coordinates
                // Alignment(-1, -1) = top-left, Alignment(0, 0) = center, Alignment(1, 1) = bottom-right
                final left = (screenWidth / 2) + (alignment.x * screenWidth / 2) - halfPetWidth;
                final top = (screenHeight / 2) + (alignment.y * screenHeight / 2) - halfPetHeight;

                return IgnorePointer(
                  child: BlocSelector<GameCubit, GameCubitState, _BadgesVm?>(
                    selector: (state) {
                      return state.maybeWhen(
                        ready: (gameState, _, __) {
                          final states = gameState.pet.states;
                          return _BadgesVm(
                            hunger: states.hunger,
                            dirtiness: states.dirtiness,
                            boredom: states.boredom,
                            thresholds: gameState.configSnapshot.thresholds,
                          );
                        },
                        orElse: () => null,
                      );
                    },
                    builder: (context, badgesVm) {
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // Pet canvas with animated position and scale
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOutCubic,
                            left: left,
                            top: top,
                            child: AnimatedScale(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeOutCubic,
                              scale: scale,
                              child: petCanvas,
                            ),
                          ),
                          // Accessories are rendered in PetRenderer (inside PetCanvas)
                          // Status overlays (below) - rebuilds only when badgesVm changes
                          // Cover entire screen, use Transform to position badges relative to pet
                          if (badgesVm != null)
                            Positioned.fill(
                              child: IgnorePointer(
                                child: Transform.translate(
                                  // Shift coordinate system so that center of screen aligns with pet position
                                  // This allows Alignment in PetStateBadges to work relative to pet, not screen center
                                  offset: Offset(
                                    left + halfPetWidth - screenWidth / 2,
                                    top + halfPetHeight - screenHeight / 2,
                                  ),
                                  child: PetStateBadges(
                                    hunger: badgesVm.hunger,
                                    dirtiness: badgesVm.dirtiness,
                                    boredom: badgesVm.boredom,
                                    thresholds: badgesVm.thresholds,
                                    enabled: true,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      );
                    },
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

  Alignment _getAlignmentForRoom(int roomIndex) {
    switch (roomIndex) {
      case 0: // Main: center-ish
        return const Alignment(0.0, 0.05);
      case 1: // Bathroom: slightly right
        return const Alignment(0.55, 0.10);
      case 2: // Kitchen: slightly left
        return const Alignment(-0.55, 0.10);
      case 3: // Play: lower center-ish
        return const Alignment(0.0, 0.20);
      default:
        return Alignment.center;
    }
  }

  double _getScaleForRoom(int roomIndex) {
    switch (roomIndex) {
      case 0: // Main
        return 1.0;
      case 1: // Bathroom
        return 0.95;
      case 2: // Kitchen
        return 0.95;
      case 3: // Play
        return 1.0;
      default:
        return 1.0;
    }
  }
}
