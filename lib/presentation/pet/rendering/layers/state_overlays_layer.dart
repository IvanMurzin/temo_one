import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "../anim/pet_anim_params.dart";
import "../layout/pet_layout.dart";
import "../overlays/dirt_overlay.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class StateOverlaysLayer {
  final DirtOverlay _dirt;

  StateOverlaysLayer(this._dirt);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required PetStates states,
    required PetAnimParams anim,
  }) {
    _dirt.paint(canvas: canvas, layout: layout, paints: paints, dna: dna, states: states);
    // Note: hungry and sleepy overlays are now handled by PetStateBadges widget
  }
}
