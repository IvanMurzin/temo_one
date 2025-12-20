import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../model/pet_anchor.dart";
import "../style/outline.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class OutlineLayer {
  final PathBuilders _paths;
  final Outline _outline;

  OutlineLayer(this._paths, this._outline);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
  }) {
    final op = _outline.paint(paints);

    final bodyPath = _paths.bodyPath(dna.morphology.bodyShape, layout.bodyRect);
    canvas.drawPath(bodyPath, op);

    final headPath = _paths.headPath(dna.morphology.bodyShape, layout.headRect);
    canvas.drawPath(headPath, op);

    final leftBase = layout.anchors[PetAnchor.leftEarBase];
    final rightBase = layout.anchors[PetAnchor.rightEarBase];
    final sz = (0.95 * dna.morphology.earSize).clamp(0.7, 1.4);

    canvas.save();
    canvas.translate(layout.headRect.center.dx, layout.headRect.center.dy);
    canvas.rotate(dna.morphology.earAngle.clamp(-0.6, 0.6));
    canvas.translate(-layout.headRect.center.dx, -layout.headRect.center.dy);

    final leftEar = _paths.earPath(dna.morphology.earType, leftBase, sz, flipX: false);
    final rightEar = _paths.earPath(dna.morphology.earType, rightBase, sz, flipX: true);

    canvas.drawPath(leftEar, op);
    canvas.drawPath(rightEar, op);

    canvas.restore();

    final l = layout.anchors[PetAnchor.leftPaw];
    final r = layout.anchors[PetAnchor.rightPaw];

    final w = (0.14 * dna.morphology.limbThickness).clamp(0.10, 0.18);
    final h = (0.18 * dna.morphology.limbLength).clamp(0.12, 0.24);

    final leftPaw = _paths.pawPath(dna.morphology.pawType, l, w, h);
    final rightPaw = _paths.pawPath(dna.morphology.pawType, r, w, h);

    canvas.drawPath(leftPaw, op);
    canvas.drawPath(rightPaw, op);
  }
}
