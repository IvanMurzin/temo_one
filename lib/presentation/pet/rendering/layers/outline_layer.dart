import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../geometry/head_geometry.dart";
import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../model/pet_anchor.dart";
import "../style/outline.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class OutlineLayer {
  final PathBuilders _paths;
  final HeadGeometry _geo;
  final Outline _outline;

  OutlineLayer(this._paths, this._geo, this._outline);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
  }) {
    final op = _outline.paint(paints);

    final bodyPath = _paths.bodyPath(dna.morphology.bodyShape, layout.bodyRect);
    canvas.drawPath(bodyPath, op);

    final g = _geo.build(
      layout: layout,
      bodyShape: dna.morphology.bodyShape,
      earType: dna.morphology.earType,
      earSize: dna.morphology.earSize,
      earAngle: dna.morphology.earAngle,
    );
    canvas.drawPath(g.silhouette, op);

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
