import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../patterns/pattern_engine.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class PatternLayer {
  final PathBuilders _paths;
  final PatternEngine _engine;

  PatternLayer(this._paths, this._engine);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
  }) {
    final pattern = dna.pattern;
    if (pattern.patternType == PatternType.none) return;

    final bodyPath = _paths.bodyPath(dna.morphology.bodyShape, layout.bodyRect);
    final headPath = _paths.headPath(dna.morphology.bodyShape, layout.headRect);

    canvas.save();
    canvas.clipPath(bodyPath);

    canvas.saveLayer(layout.bodyRect, Paint());

    _engine.paintByType(
      type: pattern.patternType,
      canvas: canvas,
      clipPath: bodyPath,
      bounds: layout.bodyRect,
      color: paints.pattern,
      density: pattern.density,
      scale: pattern.scale,
      seed: pattern.seedOffset ^ 0xA11CE,
      opacity: 0.28,
    );

    final clearPaint = Paint()..blendMode = BlendMode.clear;
    canvas.drawPath(headPath, clearPaint);

    canvas.restore();
    canvas.restore();

    _engine.paintByType(
      type: pattern.patternType,
      canvas: canvas,
      clipPath: headPath,
      bounds: layout.headRect,
      color: paints.pattern,
      density: (pattern.density * 0.70).clamp(0.0, 1.0),
      scale: (pattern.scale * 0.92).clamp(0.5, 2.0),
      seed: pattern.seedOffset ^ 0xBEEF,
      opacity: 0.18,
    );
  }
}
