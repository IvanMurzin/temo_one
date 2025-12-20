import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class MuzzlePainter {
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetFaceDna face,
  }) {
    if (face.muzzleType == MuzzleType.none) return;

    final head = layout.headRect;
    final center = head.center.translate(0, head.height * 0.18);

    final w = head.width * (0.42 + 0.22 * face.muzzleSize.clamp(0.0, 1.0));
    final h = head.height * (0.30 + 0.18 * face.muzzleSize.clamp(0.0, 1.0));

    Rect r;
    switch (face.muzzleType) {
      case MuzzleType.oval:
        r = Rect.fromCenter(center: center, width: w, height: h);
        break;
      case MuzzleType.puffy:
        r = Rect.fromCenter(center: center, width: w * 1.08, height: h * 1.05);
        break;
      case MuzzleType.none:
        return;
    }

    final p = Paint()..color = paints.muzzle.withValues(alpha: 0.95);
    canvas.drawRRect(RRect.fromRectAndRadius(r, Radius.circular(r.shortestSide * 0.45)), p);

    final hl = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.06 + 0.10 * paints.highlightStrength),
          Colors.transparent,
        ],
      ).createShader(r);

    canvas.drawRRect(RRect.fromRectAndRadius(r, Radius.circular(r.shortestSide * 0.45)), hl);
  }
}
