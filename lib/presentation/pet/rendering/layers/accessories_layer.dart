import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/core/utils/logger.dart";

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
    void paintId(CosmeticItemId? id, String slotName) {
      if (id == null) return;
      final acc = _registry.byId(id.value);
      if (acc == null) {
        logger.w("Accessory not found - slot=$slotName, id=${id.value}");
        return;
      }

      acc.paint(canvas: canvas, layout: layout, paints: paints, dna: dna, anim: anim);
    }

    // Rendering order: head (bow) -> face (glasses) -> back -> hand
    paintId(cosmetics.head, "head");
    paintId(cosmetics.face, "face");
    paintId(cosmetics.back, "back");
    paintId(cosmetics.hand, "hand");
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
    if (a == null) {
      logger.w("Paws accessory not found - id=${id.value}");
      return;
    }
    a.paint(canvas: canvas, layout: layout, paints: paints, dna: dna, anim: anim);
  }
}
