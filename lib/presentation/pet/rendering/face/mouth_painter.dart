import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class MouthPainter {
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetFaceDna face,
  }) {
    final head = layout.headRect;
    final c = head.center.translate(0, head.height * 0.19);

    final stroke = Paint()
      ..color = Colors.black.withValues(alpha: 0.40)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 0.012;

    switch (face.mouthType) {
      case MouthType.smile:
        final w = head.width * 0.10;
        final path = Path()
          ..moveTo(c.dx - w, c.dy)
          ..quadraticBezierTo(c.dx, c.dy + head.height * 0.04, c.dx + w, c.dy);
        canvas.drawPath(path, stroke);
        break;

      case MouthType.o:
        final r = Rect.fromCenter(center: c, width: head.width * 0.08, height: head.height * 0.06);
        canvas.drawOval(r, stroke);
        break;

      case MouthType.kitty:
        final w = head.width * 0.06;
        final h = head.height * 0.03;
        final p = Path()
          ..moveTo(c.dx - w, c.dy)
          ..quadraticBezierTo(c.dx - w * 0.5, c.dy + h, c.dx, c.dy)
          ..quadraticBezierTo(c.dx + w * 0.5, c.dy + h, c.dx + w, c.dy);
        canvas.drawPath(p, stroke);
        break;

      case MouthType.grin:
        final w = head.width * 0.12;
        final p = Path()
          ..moveTo(c.dx - w, c.dy)
          ..quadraticBezierTo(c.dx, c.dy + head.height * 0.05, c.dx + w, c.dy);
        canvas.drawPath(p, stroke);

        final teeth = Paint()
          ..color = Colors.white.withValues(alpha: 0.20)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.008;
        canvas.drawLine(
          Offset(c.dx - w * 0.35, c.dy + head.height * 0.015),
          Offset(c.dx + w * 0.35, c.dy + head.height * 0.015),
          teeth,
        );
        break;
    }
  }
}
