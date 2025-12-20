import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class CheeksPainter {
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetFaceDna face,
  }) {
    if (face.cheekType == CheekType.none) return;

    final head = layout.headRect;
    final y = head.center.dy + head.height * 0.11;

    final left = Offset(head.center.dx - head.width * 0.22, y);
    final right = Offset(head.center.dx + head.width * 0.22, y);

    final baseOpacity = (0.10 + 0.35 * paints.blushStrength).clamp(0.10, 0.45);

    if (face.cheekType == CheekType.blush) {
      final p = Paint()
        ..color = paints.blush.withValues(alpha: baseOpacity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawCircle(left, head.width * 0.050, p);
      canvas.drawCircle(right, head.width * 0.050, p);
      return;
    }

    if (face.cheekType == CheekType.spots) {
      final p = Paint()
        ..color = paints.pattern.withValues(alpha: 0.30 + 0.25 * paints.blushStrength);
      canvas.drawCircle(left.translate(-head.width * 0.02, 0), head.width * 0.018, p);
      canvas.drawCircle(
        left.translate(head.width * 0.02, head.height * 0.01),
        head.width * 0.014,
        p,
      );

      canvas.drawCircle(right.translate(head.width * 0.02, 0), head.width * 0.018, p);
      canvas.drawCircle(
        right.translate(-head.width * 0.02, head.height * 0.01),
        head.width * 0.014,
        p,
      );
    }
  }
}
