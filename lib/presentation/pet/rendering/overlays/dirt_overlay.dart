import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/core/random/seeded_rng.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class DirtOverlay {
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required PetStates states,
    required GameConfig config,
  }) {
    final dirt = states.dirtiness.clamp(0, 100);
    final threshold = config.thresholds.dirtinessRenderStart;
    if (dirt < threshold) return;

    final t = ((dirt - threshold) / (100 - threshold)).clamp(0.0, 1.0);
    final rng = SeededRng(dna.pattern.seedOffset ^ 0xD1A7);

    final dirtColor = Color.lerp(
      Colors.brown.shade700,
      Colors.black,
      0.25,
    )!.withValues(alpha: 0.10 + 0.18 * t);
    final p = Paint()
      ..color = dirtColor
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    void smudge(Rect bounds, int count) {
      for (int i = 0; i < count; i++) {
        final x = rng.doubleInRange(bounds.left, bounds.right);
        final y = rng.doubleInRange(bounds.top, bounds.bottom);
        final w = bounds.shortestSide * rng.doubleInRange(0.05, 0.12) * (0.7 + 0.9 * t);
        final h = w * rng.doubleInRange(0.45, 0.95);
        final r = Rect.fromCenter(center: Offset(x, y), width: w, height: h);
        canvas.drawRRect(RRect.fromRectAndRadius(r, Radius.circular(w * 0.5)), p);
      }
    }

    smudge(layout.bodyRect, (2 + 6 * t).round());
    smudge(layout.headRect, (1 + 4 * t).round());
  }
}
