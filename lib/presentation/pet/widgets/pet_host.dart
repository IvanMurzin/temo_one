import "dart:math" as math;

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/pet/reactions/pet_reaction.dart";
import "package:temo_one/presentation/pet/reactions/pet_reaction_controller.dart";
import "package:temo_one/presentation/pet/widget/pet_canvas.dart";
import "package:temo_one/presentation/pet/widget/pet_state_badges.dart";
import "package:temo_one/presentation/pet/widgets/pet_reaction_fx_overlay.dart";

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
/// Applies micro-move animations based on pet reactions.
class PetHost extends StatefulWidget {
  final int currentRoomIndex;
  final PetReactionController reactionController;

  const PetHost({super.key, required this.currentRoomIndex, required this.reactionController});

  @override
  State<PetHost> createState() => _PetHostState();
}

class _PetHostState extends State<PetHost> with SingleTickerProviderStateMixin {
  late final AnimationController _micro;
  PetReaction? _active;

  /// Micro-move transform parameters.
  static const double _feedScaleBump = 0.04;
  static const double _cleanShakeAmplitude = 0.05;
  static const double _cleanShakeFrequency = 4.0;
  static const double _playJumpBase = 10.0;

  @override
  void initState() {
    super.initState();
    _micro = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
    widget.reactionController.addListener(_onReaction);
  }

  @override
  void didUpdateWidget(covariant PetHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.reactionController != widget.reactionController) {
      oldWidget.reactionController.removeListener(_onReaction);
      widget.reactionController.addListener(_onReaction);
    }
  }

  @override
  void dispose() {
    widget.reactionController.removeListener(_onReaction);
    _micro.dispose();
    super.dispose();
  }

  /// Animation durations for different reaction types (in milliseconds).
  static const Map<PetReactionKind, int> _animationDurations = {
    PetReactionKind.feed: 420,
    PetReactionKind.clean: 520,
    PetReactionKind.play: 520,
  };

  void _onReaction() {
    final reaction = widget.reactionController.value;
    if (reaction == null) {
      return;
    }

    _active = reaction;

    final durationMs = _animationDurations[reaction.kind] ?? 420;
    _micro.duration = Duration(milliseconds: durationMs);
    _micro.forward(from: 0);
  }

  /// Calculates micro-move transform (scale, rotation, translation) for the reaction.
  _MicroMoveTransform _calculateMicroMoveTransform({
    required PetReactionKind kind,
    required double intensity,
    required double progress,
  }) {
    double scale = 1.0;
    double rotation = 0.0;
    Offset translation = Offset.zero;

    switch (kind) {
      case PetReactionKind.feed:
        // Scale bump: 1.0 -> 1.06 -> 1.0
        final bump = progress < 0.5 ? progress / 0.5 : 1.0 - (progress - 0.5) / 0.5;
        scale = 1.0 + (_feedScaleBump + _feedScaleBump * intensity) * bump;
        break;

      case PetReactionKind.clean:
        // Shake: rotation -4°..+4°..0 with slight horizontal translation
        final shake =
            math.sin(progress * math.pi * _cleanShakeFrequency) *
            (_cleanShakeAmplitude + 0.04 * intensity);
        rotation = shake;
        translation = Offset(shake * 10, 0);
        break;

      case PetReactionKind.play:
        // Jump up: 10-20px vertical translation
        final jump = math.sin(progress * math.pi) * (_playJumpBase + _playJumpBase * intensity);
        translation = Offset(0, -jump);
        break;
    }

    return _MicroMoveTransform(scale: scale, rotation: rotation, translation: translation);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameCubitState>(
      builder: (context, state) {
        return state.maybeMap(
          ready: (state) {
            final gameState = state.gameState;
            final pet = gameState.pet;

            // Position and scale based on room
            final alignment = _getAlignmentForRoom(widget.currentRoomIndex);
            final scale = _getScaleForRoom(widget.currentRoomIndex);

            // PetCanvas is stable child - doesn't rebuild when badges data changes
            final petCanvas = RepaintBoundary(
              child: PetCanvas(
                pet: pet,
                config: gameState.configSnapshot,
                animationsEnabled: true, // Always enabled - pause only on app background
              ),
            );

            // Content: PetCanvas + FX overlay (FX moves together with micro-move animations).
            final content = Stack(
              alignment: Alignment.center,
              children: [
                petCanvas,
                // FX overlay positioned relative to center of Stack (aligns with PetCanvas center).
                Center(child: PetReactionFxOverlay(reaction: widget.reactionController)),
              ],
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
                      return state.maybeMap(
                        ready: (state) {
                          final gameState = state.gameState;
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
                          // Pet canvas with animated position and scale + micro-move
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOutCubic,
                            left: left,
                            top: top,
                            child: AnimatedScale(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeOutCubic,
                              scale: scale,
                              child: AnimatedBuilder(
                                animation: _micro,
                                child: content,
                                builder: (context, child) {
                                  final reaction = _active;
                                  if (reaction == null) {
                                    return child!;
                                  }

                                  final intensity = reaction.intensity.clamp(0.0, 1.0);
                                  final progress = Curves.easeOutCubic.transform(_micro.value);

                                  final transform = _calculateMicroMoveTransform(
                                    kind: reaction.kind,
                                    intensity: intensity,
                                    progress: progress,
                                  );

                                  return Transform.translate(
                                    offset: transform.translation,
                                    child: Transform.rotate(
                                      angle: transform.rotation,
                                      child: Transform.scale(scale: transform.scale, child: child),
                                    ),
                                  );
                                },
                              ),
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

/// Micro-move transform parameters for pet reaction animations.
class _MicroMoveTransform {
  final double scale;
  final double rotation;
  final Offset translation;

  const _MicroMoveTransform({
    required this.scale,
    required this.rotation,
    required this.translation,
  });
}
