import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "gradient_pattern.dart";
import "speckle_pattern.dart";
import "spot_pattern.dart";
import "stripe_pattern.dart";

abstract interface class PetPatternPainter {
  void paint({
    required Canvas canvas,
    required Path clipPath,
    required Rect bounds,
    required Color color,
    required double density,
    required double scale,
    required int seed,
    required double opacity,
  });
}

@lazySingleton
class PatternEngine {
  final SpotPattern _spots;
  final StripePattern _stripes;
  final SpecklePattern _speckles;
  final GradientPattern _gradient;

  PatternEngine(this._spots, this._stripes, this._speckles, this._gradient);

  void paintByType({
    required PatternType type,
    required Canvas canvas,
    required Path clipPath,
    required Rect bounds,
    required Color color,
    required double density,
    required double scale,
    required int seed,
    required double opacity,
  }) {
    final p = switch (type) {
      PatternType.none => null,
      PatternType.spots => _spots,
      PatternType.stripes => _stripes,
      PatternType.speckles => _speckles,
      PatternType.gradient => _gradient,
    };

    if (p == null) return;

    p.paint(
      canvas: canvas,
      clipPath: clipPath,
      bounds: bounds,
      color: color,
      density: density,
      scale: scale,
      seed: seed,
      opacity: opacity,
    );
  }
}
