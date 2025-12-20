import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "../anim/pet_anim_params.dart";
import "../layout/pet_layout.dart";
import "../overlays/dirt_overlay.dart";
import "../overlays/hungry_overlay.dart";
import "../overlays/sleepy_overlay.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class StateOverlaysLayer {
  final DirtOverlay _dirt;
  final HungryOverlay _hungry;
  final SleepyOverlay _sleepy;

  StateOverlaysLayer(this._dirt, this._hungry, this._sleepy);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required PetStates states,
    required PetAnimParams anim,
  }) {
    _dirt.paint(canvas: canvas, layout: layout, paints: paints, dna: dna, states: states);
    // _hungry.paint отключен — используем PetStateBadges вместо этого
    // _hungry.paint(canvas: canvas, layout: layout, paints: paints, states: states, anim: anim);
    // _sleepy.paint отключен — используем PetStateBadges вместо этого
    // _sleepy.paint(canvas: canvas, layout: layout, paints: paints, states: states, anim: anim);
  }
}
