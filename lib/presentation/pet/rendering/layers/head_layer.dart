import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../anim/pet_anim_params.dart";
import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../model/pet_anchor.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class HeadLayer {
  final PathBuilders _paths;

  HeadLayer(this._paths);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetAnimParams anim,
    required BodyShape bodyShape,
    required EarType earType,
    required double earSize,
    required double earAngle,
  }) {
    final headPath = _paths.headPath(bodyShape, layout.headRect);

    final headPaint = Paint()..color = paints.base;
    canvas.drawPath(headPath, headPaint);

    final highlightPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.08 + 0.16 * paints.highlightStrength),
          Colors.transparent,
        ],
      ).createShader(layout.headRect);
    canvas.drawPath(headPath, highlightPaint);

    _paintEars(
      canvas: canvas,
      layout: layout,
      paints: paints,
      earType: earType,
      earSize: earSize,
      earAngle: earAngle,
    );
  }

  Path _shrink(Path p, double k) {
    final b = p.getBounds();
    final m = Matrix4.identity()
      // ignore: deprecated_member_use
      ..translate(b.center.dx, b.center.dy)
      // ignore: deprecated_member_use
      ..scale(k, k)
      // ignore: deprecated_member_use
      ..translate(-b.center.dx, -b.center.dy);
    return p.transform(m.storage);
  }

  void _paintEars({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required EarType earType,
    required double earSize,
    required double earAngle,
  }) {
    final leftBase = layout.anchors[PetAnchor.leftEarBase];
    final rightBase = layout.anchors[PetAnchor.rightEarBase];

    final outer = Paint()..color = paints.secondary.withValues(alpha: 0.95);
    final inner = Paint()..color = paints.accent.withValues(alpha: 0.45);

    final sz = (0.95 * earSize).clamp(0.7, 1.4);

    canvas.save();
    canvas.translate(layout.headRect.center.dx, layout.headRect.center.dy);
    canvas.rotate(earAngle.clamp(-0.6, 0.6));
    canvas.translate(-layout.headRect.center.dx, -layout.headRect.center.dy);

    final left = _paths.earPath(earType, leftBase, sz, flipX: false);
    final right = _paths.earPath(earType, rightBase, sz, flipX: true);

    canvas.drawPath(left, outer);
    canvas.drawPath(right, outer);

    final innerLeft = _shrink(left, 0.78);
    final innerRight = _shrink(right, 0.78);
    canvas.drawPath(innerLeft, inner);
    canvas.drawPath(innerRight, inner);

    canvas.restore();
  }
}
