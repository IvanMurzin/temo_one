import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../anim/pet_anim_params.dart";
import "../geometry/head_geometry.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class HeadLayer {
  final HeadGeometry _geo;

  HeadLayer(this._geo);

  // In this layer we draw ONLY the base (without highlight/inner),
  // to avoid seams. Material is applied in FxLayer in one pass.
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
    final g = _geo.build(
      layout: layout,
      bodyShape: bodyShape,
      earType: earType,
      earSize: earSize,
      earAngle: earAngle,
    );

    canvas.drawPath(g.silhouette, Paint()..color = paints.base);
  }
}
