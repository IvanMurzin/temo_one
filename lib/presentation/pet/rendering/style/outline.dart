import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "pet_paint_factory.dart";

@lazySingleton
class Outline {
  const Outline();

  double strokeWidth(PetPaints paints) {
    return (0.0055 + 0.0065 * paints.outlineStrength).clamp(0.0045, 0.012);
  }

  Paint paint(PetPaints paints, {double multiplier = 1.0}) {
    final w = strokeWidth(paints) * multiplier;
    return Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = Colors.black.withValues(
        alpha: (0.08 + 0.16 * paints.outlineStrength).clamp(0.08, 0.24),
      );
  }
}
