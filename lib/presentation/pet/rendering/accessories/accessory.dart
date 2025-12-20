import "package:flutter/material.dart";

import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../anim/pet_anim_params.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

abstract interface class Accessory {
  String get id;

  CosmeticSlot get slot;

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required PetAnimParams anim,
  });
}
