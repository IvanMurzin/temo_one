import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_dna.dart";

class PetPaints {
  final Color base;
  final Color secondary;
  final Color accent;

  final Color belly;
  final Color muzzle;
  final Color blush;
  final Color sclera;
  final Color pupil;
  final Color pattern;

  final double outlineStrength;
  final double shadowStrength;
  final double highlightStrength;
  final double blushStrength;

  const PetPaints({
    required this.base,
    required this.secondary,
    required this.accent,
    required this.belly,
    required this.muzzle,
    required this.blush,
    required this.sclera,
    required this.pupil,
    required this.pattern,
    required this.outlineStrength,
    required this.shadowStrength,
    required this.highlightStrength,
    required this.blushStrength,
  });
}

@lazySingleton
class PetPaintFactory {
  PetPaints fromDna(PetDna dna) {
    Color c(int argb) => Color(argb);

    return PetPaints(
      base: c(dna.palette.base.value),
      secondary: c(dna.palette.secondary.value),
      accent: c(dna.palette.accent.value),
      belly: c(dna.palette.belly.value),
      muzzle: c(dna.palette.muzzle.value),
      blush: c(dna.palette.blush.value),
      sclera: c(dna.palette.eyeSclera.value),
      pupil: c(dna.palette.pupil.value),
      pattern: c(dna.palette.pattern.value),
      outlineStrength: dna.style.outlineStrength.clamp(0.0, 1.0),
      shadowStrength: dna.style.shadowStrength.clamp(0.0, 1.0),
      highlightStrength: dna.style.highlightStrength.clamp(0.0, 1.0),
      blushStrength: dna.style.blushStrength.clamp(0.0, 1.0),
    );
  }
}
