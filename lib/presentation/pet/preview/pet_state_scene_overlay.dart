import "dart:math" as math;

import "package:flutter/material.dart";

import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "package:temo_one/domain/pet/service/pet_condition_service.dart";

class PetStateSceneOverlay extends StatelessWidget {
  final PetStates states;
  final GameConfig config;
  final bool enabled;
  final Duration duration;

  const PetStateSceneOverlay({
    super.key,
    required this.states,
    required this.config,
    required this.enabled,
    this.duration = const Duration(milliseconds: 280),
  });

  Color _mix3(Color a, double wa, Color b, double wb, Color c, double wc) {
    final s = wa + wb + wc;
    if (s <= 1e-6) return Colors.transparent;
    int ch(double x) => x.round().clamp(0, 255);

    final r =
        ((a.r * 255.0).round() * wa + (b.r * 255.0).round() * wb + (c.r * 255.0).round() * wc) / s;
    final g =
        ((a.g * 255.0).round() * wa + (b.g * 255.0).round() * wb + (c.g * 255.0).round() * wc) / s;
    final bl =
        ((a.b * 255.0).round() * wa + (b.b * 255.0).round() * wb + (c.b * 255.0).round() * wc) / s;

    return Color.fromARGB(255, ch(r), ch(g), ch(bl));
  }

  @override
  Widget build(BuildContext context) {
    if (!enabled) return const SizedBox.shrink();

    final conditionService = PetConditionService();
    // Normalized values (0..1) after thresholds
    final ht = conditionService.hungerNorm(states, config);
    final dt = conditionService.dirtinessNorm(states, config);
    final st = conditionService.sleepinessNorm(states, config);

    // Animate each channel (works great even with sliders)
    return IgnorePointer(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: ht),
        duration: duration,
        curve: Curves.easeOutCubic,
        builder: (context, aH, _) {
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: dt),
            duration: duration,
            curve: Curves.easeOutCubic,
            builder: (context, aD, __) {
              return TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: st),
                duration: duration,
                curve: Curves.easeOutCubic,
                builder: (context, aS, ___) {
                  // Palette (minimalistic, plush-friendly)
                  final hungryColor = const Color(0xFFFFC76A); // warm amber
                  final dirtyColor = const Color(0xFF8AA38B); // muted green-grey
                  final sleepyColor = const Color(0xFF7E8BFF); // soft indigo

                  // Weighted tint color
                  final tint = _mix3(hungryColor, aH, dirtyColor, aD, sleepyColor, aS);

                  // Intensities (tuned to be visible but not "instagram filter")
                  final tintAlpha = (0.06 + 0.18 * (0.8 * aH + 0.9 * aD + 1.0 * aS)).clamp(
                    0.0,
                    0.26,
                  );

                  // Spotlight behind pet (slightly above center)
                  final spotAlpha = (0.08 + 0.22 * math.max(aH, math.max(aD, aS))).clamp(0.0, 0.28);

                  // Vignette (sleepy/dirty stronger)
                  final vignetteAlpha = (0.08 + 0.22 * (0.65 * aS + 0.55 * aD)).clamp(0.0, 0.26);

                  // Bottom shade (grounding)
                  final bottomAlpha = (0.08 + 0.18 * (0.55 * aS + 0.35 * aD)).clamp(0.0, 0.22);

                  return Stack(
                    children: [
                      // 1) Soft global tint
                      Positioned.fill(
                        child: Container(color: tint.withValues(alpha: tintAlpha)),
                      ),

                      // 2) Spotlight / glow behind pet
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              center: const Alignment(0.0, -0.20),
                              radius: 0.95,
                              colors: [
                                // warm-ish if hungry, cool-ish if sleepy, mixed overall
                                tint.withValues(alpha: spotAlpha),
                                Colors.transparent,
                              ],
                              stops: const [0.0, 0.80],
                            ),
                          ),
                        ),
                      ),

                      // 3) Bottom shade (adds depth, reduces "floating")
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: bottomAlpha),
                              ],
                              stops: const [0.55, 1.0],
                            ),
                          ),
                        ),
                      ),

                      // 4) Vignette
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              center: const Alignment(0.0, -0.10),
                              radius: 1.15,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: vignetteAlpha),
                              ],
                              stops: const [0.60, 1.0],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
