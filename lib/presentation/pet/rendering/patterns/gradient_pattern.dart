import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "pattern_engine.dart";

@lazySingleton
class GradientPattern implements PetPatternPainter {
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
    final d = density.clamp(0.0, 1.0);

    canvas.save();
    canvas.clipPath(clipPath);

    final grad = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          color.withValues(alpha: opacity * (0.10 + 0.20 * d)),
          color.withValues(alpha: opacity * (0.30 + 0.30 * d)),
        ],
      ).createShader(bounds);

    canvas.drawRect(bounds, grad);

    final shade = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          Colors.black.withValues(alpha: 0.06 + 0.10 * d),
        ],
      ).createShader(bounds);

    canvas.drawRect(bounds, shade);

    canvas.restore();
  }
}
