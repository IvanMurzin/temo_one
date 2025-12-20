import "dart:math";

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class ShadowLayer {
  void paint({
    required Canvas canvas,
    required Size size,
    required Offset center,
    required double scale,
    required PetLayoutData layout,
    required PetPaints paints,
    required double bobDyN,
  }) {
    final bodyW = layout.bodyRect.width;
    final bodyH = layout.bodyRect.height;

    final shadowWn = min(0.80, bodyW * 1.05);
    final shadowHn = max(0.10, bodyH * 0.14);

    final shadowCenterN = Offset(0.0, layout.groundY + bobDyN);

    final shadowCenterPx = Offset(
      center.dx + shadowCenterN.dx * scale,
      center.dy + shadowCenterN.dy * scale,
    );

    final rect = Rect.fromCenter(
      center: shadowCenterPx,
      width: shadowWn * scale,
      height: shadowHn * scale,
    );

    final p = Paint()
      ..color = Colors.black.withValues(alpha: 0.10 + 0.22 * paints.shadowStrength)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 10 + 14 * paints.shadowStrength);

    canvas.drawOval(rect, p);
  }
}
