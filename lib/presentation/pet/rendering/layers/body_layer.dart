import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../anim/pet_anim_params.dart";
import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class BodyLayer {
  final PathBuilders _paths;

  BodyLayer(this._paths);

  // Только база. Весь объем — в FxLayer одним проходом.
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetAnimParams anim,
    required BodyShape bodyShape,
  }) {
    final bodyPath = _paths.bodyPath(bodyShape, layout.bodyRect);
    canvas.drawPath(bodyPath, Paint()..color = paints.base);
  }
}
