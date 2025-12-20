import "dart:math";

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_states.dart";
import "../anim/pet_anim_params.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class SleepyOverlay {
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetStates states,
    required PetAnimParams anim,
  }) {
    final s = states.sleepiness.clamp(0, 100);
    if (s < 60) return;

    final t = ((s - 60) / 40).clamp(0.0, 1.0);
    final head = layout.headRect;

    final float = sin(anim.bob * pi) * 0.012;
    final base = Offset(head.center.dx - head.width * 0.34, head.top - head.height * 0.10 + float);

    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.012
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = Colors.black.withValues(alpha: 0.18 + 0.22 * t);

    void drawZ(Offset o, double size) {
      final w = size;
      final h = size * 0.70;
      canvas.drawLine(o, o.translate(w, 0), p);
      canvas.drawLine(o.translate(w, 0), o.translate(0, h), p);
      canvas.drawLine(o.translate(0, h), o.translate(w, h), p);
    }

    drawZ(base, head.width * 0.12);
    drawZ(base.translate(head.width * 0.10, -head.height * 0.10), head.width * 0.09);
    drawZ(base.translate(head.width * 0.17, -head.height * 0.18), head.width * 0.07);
  }
}
