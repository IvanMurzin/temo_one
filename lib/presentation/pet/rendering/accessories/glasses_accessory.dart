import "dart:math";

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../anim/pet_anim_params.dart";
import "../layout/pet_layout.dart";
import "../model/pet_anchor.dart";
import "../style/outline.dart";
import "../style/pet_paint_factory.dart";
import "accessory.dart";

@lazySingleton
class GlassesAccessory implements Accessory {
  @override
  String get id => "glasses.round";

  @override
  CosmeticSlot get slot => CosmeticSlot.face;

  final Outline _outline;
  GlassesAccessory(this._outline);

  @override
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required PetAnimParams anim,
  }) {
    final head = layout.headRect;
    final fc = layout.anchors[PetAnchor.faceCenter];

    final lensR = head.width * 0.085;
    final spacing = head.width * 0.11;

    final left = fc.translate(-spacing, -head.height * 0.02);
    final right = fc.translate(spacing, -head.height * 0.02);

    final frame = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _outline.strokeWidth(paints) * 0.85
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = Colors.black.withValues(alpha: 0.35);

    final lens = Paint()
      ..color = Colors.white.withValues(alpha: 0.07 + 0.10 * paints.highlightStrength);

    canvas.drawCircle(left, lensR, lens);
    canvas.drawCircle(right, lensR, lens);

    canvas.drawCircle(left, lensR, frame);
    canvas.drawCircle(right, lensR, frame);

    canvas.drawLine(left.translate(lensR * 0.85, 0), right.translate(-lensR * 0.85, 0), frame);

    final hl = Paint()
      ..color = Colors.white.withValues(alpha: 0.12 + 0.10 * paints.highlightStrength)
      ..strokeWidth = frame.strokeWidth * 0.75
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    void arc(Offset c) {
      final r = Rect.fromCircle(
        center: c.translate(-lensR * 0.20, -lensR * 0.20),
        radius: lensR * 0.95,
      );
      canvas.drawArc(r, -pi / 2.2, pi / 4.8, false, hl);
    }

    arc(left);
    arc(right);
  }
}
