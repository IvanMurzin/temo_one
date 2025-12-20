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

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetAnimParams anim,
    required BodyShape bodyShape,
  }) {
    final bodyPath = _paths.bodyPath(bodyShape, layout.bodyRect);

    final basePaint = Paint()..color = paints.base;
    canvas.drawPath(bodyPath, basePaint);

    final bellyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          paints.belly.withValues(alpha: 0.10 + 0.18 * paints.highlightStrength),
          Colors.transparent,
        ],
      ).createShader(layout.bodyRect);
    canvas.drawPath(bodyPath, bellyPaint);

    final shadePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          Colors.black.withValues(alpha: 0.10 + 0.16 * paints.shadowStrength),
        ],
      ).createShader(layout.bodyRect);
    canvas.drawPath(bodyPath, shadePaint);
  }
}
