import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";
import "../style/shading.dart";

@lazySingleton
class FxLayer {
  final PathBuilders _paths;
  final Shading _shading;

  FxLayer(this._paths, this._shading);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
  }) {
    final bodyPath = _paths.bodyPath(dna.morphology.bodyShape, layout.bodyRect);
    final headPath = _paths.headPath(dna.morphology.bodyShape, layout.headRect);

    _shading.paintContactShadowBetweenHeadAndBody(
      canvas: canvas,
      headRect: layout.headRect,
      bodyRect: layout.bodyRect,
      paints: paints,
    );

    _shading.paintPlush(
      canvas: canvas,
      clipPath: bodyPath,
      bounds: layout.bodyRect,
      paints: paints,
      strength: 1.0,
    );

    _shading.paintPlush(
      canvas: canvas,
      clipPath: headPath,
      bounds: layout.headRect,
      paints: paints,
      strength: 0.85,
    );

    final glint = Paint()
      ..color = Colors.white.withValues(
        alpha: (0.04 + 0.10 * paints.highlightStrength).clamp(0.04, 0.14),
      )
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    canvas.save();
    canvas.clipPath(headPath);
    canvas.drawCircle(
      layout.headRect.center.translate(
        -layout.headRect.width * 0.18,
        -layout.headRect.height * 0.18,
      ),
      layout.headRect.shortestSide * 0.10,
      glint,
    );
    canvas.restore();
  }
}
