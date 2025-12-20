import "dart:math";

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class NosePainter {
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetFaceDna face,
  }) {
    final head = layout.headRect;
    final c = head.center.translate(0, head.height * 0.10);

    final p = Paint()..color = Colors.black.withValues(alpha: 0.35);

    switch (face.noseType) {
      case NoseType.dot:
        canvas.drawCircle(c, head.width * 0.020, p);
        break;
      case NoseType.triangle:
        final w = head.width * 0.050;
        final h = head.height * 0.035;
        final path = Path()
          ..moveTo(c.dx, c.dy + h * 0.5)
          ..lineTo(c.dx - w * 0.5, c.dy - h * 0.5)
          ..lineTo(c.dx + w * 0.5, c.dy - h * 0.5)
          ..close();
        canvas.drawPath(path, p);

        final hl = Paint()..color = Colors.white.withValues(alpha: 0.10);
        canvas.drawCircle(c.translate(-w * 0.12, -h * 0.12), min(w, h) * 0.12, hl);
        break;
    }
  }
}
