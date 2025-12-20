import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/core/random/seeded_rng.dart";

import "pattern_engine.dart";

@lazySingleton
class SpotPattern implements PetPatternPainter {
  @override
  void paint({
    required Canvas canvas,
    required Path clipPath,
    required Rect bounds,
    required Color color,
    required double density,
    required double scale,
    required int seed,
    required double opacity,
  }) {
    final rng = SeededRng(seed);
    final d = density.clamp(0.0, 1.0);
    final sc = scale.clamp(0.5, 2.0);

    final target = (4 + d * 14).round().clamp(3, 18);

    canvas.save();
    canvas.clipPath(clipPath);

    final base = Paint()..color = color.withValues(alpha: opacity * (0.55 + 0.45 * d));
    final soft = Paint()..color = color.withValues(alpha: opacity * 0.35);

    int placed = 0;
    int attempts = 0;
    final maxAttempts = target * 18;

    while (placed < target && attempts < maxAttempts) {
      attempts++;

      final x = rng.doubleInRange(bounds.left, bounds.right);
      final y = rng.doubleInRange(bounds.top, bounds.bottom);
      final p = Offset(x, y);

      final r = bounds.shortestSide * rng.doubleInRange(0.05, 0.11) * sc;
      canvas.drawCircle(p, r, soft);
      canvas.drawCircle(p.translate(r * 0.08, r * 0.05), r * 0.72, base);

      placed++;
    }

    canvas.restore();
  }
}
