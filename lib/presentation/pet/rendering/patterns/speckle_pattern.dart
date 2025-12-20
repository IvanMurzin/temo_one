import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/core/random/seeded_rng.dart";

import "pattern_engine.dart";

@lazySingleton
class SpecklePattern implements PetPatternPainter {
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

    final count = (18 + d * 140).round().clamp(18, 160);
    final baseR = bounds.shortestSide * (0.010 * sc).clamp(0.006, 0.020);

    canvas.save();
    canvas.clipPath(clipPath);

    final p = Paint()..color = color.withValues(alpha: opacity * (0.22 + 0.28 * d));

    for (int i = 0; i < count; i++) {
      final x = rng.doubleInRange(bounds.left, bounds.right);
      final y = rng.doubleInRange(bounds.top, bounds.bottom);
      final r = baseR * rng.doubleInRange(0.6, 1.6);
      canvas.drawCircle(Offset(x, y), r, p);
    }

    canvas.restore();
  }
}
