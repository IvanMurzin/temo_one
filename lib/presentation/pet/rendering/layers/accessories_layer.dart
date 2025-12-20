import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../accessories/accessory_registry.dart";
import "../anim/pet_anim_params.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class AccessoriesLayer {
  final AccessoryRegistry _registry;

  AccessoriesLayer(this._registry);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required PetAnimParams anim,
    required EquippedCosmetics cosmetics,
  }) {
    void paintId(CosmeticItemId? id) {
      if (id == null) return;
      final acc = _registry.byId(id.value);
      if (acc == null) return;
      acc.paint(canvas: canvas, layout: layout, paints: paints, dna: dna, anim: anim);
    }

    // Rendering order: head (bow) -> face (glasses) -> back -> hand
    paintId(cosmetics.head);
    paintId(cosmetics.face);
    paintId(cosmetics.back);
    paintId(cosmetics.hand);
  }

  void paintPaws({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required PetAnimParams anim,
    required EquippedCosmetics cosmetics,
  }) {
    final id = cosmetics.paws;
    if (id == null) return;
    final a = _registry.byId(id.value);
    if (a == null) return;
    a.paint(canvas: canvas, layout: layout, paints: paints, dna: dna, anim: anim);
  }
}
