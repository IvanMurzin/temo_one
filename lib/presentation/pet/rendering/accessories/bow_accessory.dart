import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../anim/pet_anim_params.dart";
import "../layout/pet_layout.dart";
import "../model/pet_anchor.dart";
import "../style/outline.dart";
import "../style/pet_paint_factory.dart";
import "accessory.dart";

@lazySingleton
class BowAccessory implements Accessory {
  @override
  String get id => "bow.cute";

  @override
  CosmeticSlot get slot => CosmeticSlot.head;

  final Outline _outline;
  BowAccessory(this._outline);

  @override
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required PetAnimParams anim,
  }) {
    final head = layout.headRect;
    final top = layout.anchors[PetAnchor.headTop].translate(0, head.height * 0.06);

    final w = head.width * 0.18;
    final h = head.height * 0.10;

    final left = Rect.fromCenter(center: top.translate(-w * 0.35, 0), width: w * 0.70, height: h);
    final right = Rect.fromCenter(center: top.translate(w * 0.35, 0), width: w * 0.70, height: h);
    final knot = Rect.fromCenter(center: top, width: w * 0.20, height: h * 0.55);

    final fill = Paint()..color = paints.accent.withValues(alpha: 0.92);
    final outline = _outline.paint(paints);

    canvas.drawRRect(RRect.fromRectAndRadius(left, Radius.circular(h * 0.45)), fill);
    canvas.drawRRect(RRect.fromRectAndRadius(right, Radius.circular(h * 0.45)), fill);
    canvas.drawRRect(RRect.fromRectAndRadius(knot, Radius.circular(h * 0.30)), fill);

    canvas.drawRRect(RRect.fromRectAndRadius(left, Radius.circular(h * 0.45)), outline);
    canvas.drawRRect(RRect.fromRectAndRadius(right, Radius.circular(h * 0.45)), outline);
    canvas.drawRRect(RRect.fromRectAndRadius(knot, Radius.circular(h * 0.30)), outline);

    final hl = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.10 + 0.10 * paints.highlightStrength),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCenter(center: top, width: w * 1.1, height: h * 1.2));

    canvas.drawRRect(RRect.fromRectAndRadius(left, Radius.circular(h * 0.45)), hl);
    canvas.drawRRect(RRect.fromRectAndRadius(right, Radius.circular(h * 0.45)), hl);
  }
}
