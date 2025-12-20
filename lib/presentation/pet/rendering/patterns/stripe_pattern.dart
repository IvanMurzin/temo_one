import "dart:math";

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/core/random/seeded_rng.dart";

import "pattern_engine.dart";

@lazySingleton
class StripePattern implements PetPatternPainter {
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

    final stripeW = bounds.shortestSide * (0.055 * sc).clamp(0.03, 0.10);
    final gap = bounds.shortestSide * (0.070 + (1.0 - d) * 0.090);

    final angle = rng.doubleInRange(-0.50, -0.20);

    canvas.save();
    canvas.clipPath(clipPath);

    canvas.translate(bounds.center.dx, bounds.center.dy);
    canvas.rotate(angle);
    canvas.translate(-bounds.center.dx, -bounds.center.dy);

    final p = Paint()..color = color.withValues(alpha: opacity * (0.45 + 0.35 * d));

    final diag = sqrt(bounds.width * bounds.width + bounds.height * bounds.height);
    final startX = bounds.center.dx - diag;
    final endX = bounds.center.dx + diag;

    double x = startX;
    while (x < endX) {
      final rect = Rect.fromLTWH(x, bounds.top - diag, stripeW, bounds.height + 2 * diag);
      canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(stripeW * 0.45)), p);
      x += stripeW + gap;
    }

    canvas.restore();
  }
}
