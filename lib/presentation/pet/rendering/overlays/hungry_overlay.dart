import "dart:math";

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_states.dart";
import "../anim/pet_anim_params.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class HungryOverlay {
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetStates states,
    required PetAnimParams anim,
  }) {
    final h = states.hunger.clamp(0, 100);
    if (h < 55) return;

    final t = ((h - 55) / 45).clamp(0.0, 1.0);

    final head = layout.headRect;
    final bob = (sin(anim.bob * pi) * 0.010);
    final c = Offset(head.center.dx + head.width * 0.30, head.top - head.height * 0.18 + bob);

    final bubbleR = head.width * 0.11;
    final bubble = Paint()..color = Colors.white.withValues(alpha: 0.60 + 0.25 * t);
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.010
      ..strokeCap = StrokeCap.round
      ..color = Colors.black.withValues(alpha: 0.18 + 0.18 * t);

    canvas.drawCircle(c, bubbleR, bubble);
    canvas.drawCircle(c, bubbleR, stroke);

    final fork = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.010
      ..strokeCap = StrokeCap.round
      ..color = Colors.black.withValues(alpha: 0.25 + 0.25 * t);

    final top = c.translate(0, -bubbleR * 0.20);
    final bottom = c.translate(0, bubbleR * 0.30);

    canvas.drawLine(top.translate(0, bubbleR * 0.10), bottom, fork);
    canvas.drawLine(
      top.translate(-bubbleR * 0.18, -bubbleR * 0.05),
      top.translate(-bubbleR * 0.18, bubbleR * 0.12),
      fork,
    );
    canvas.drawLine(top.translate(0, -bubbleR * 0.05), top.translate(0, bubbleR * 0.12), fork);
    canvas.drawLine(
      top.translate(bubbleR * 0.18, -bubbleR * 0.05),
      top.translate(bubbleR * 0.18, bubbleR * 0.12),
      fork,
    );
  }
}
