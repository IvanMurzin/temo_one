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
class ScarfAccessory implements Accessory {
  @override
  String get id => "scarf.simple";

  @override
  CosmeticSlot get slot => CosmeticSlot.neck;

  final Outline _outline;
  ScarfAccessory(this._outline);

  @override
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required PetAnimParams anim,
  }) {
    final neck = layout.anchors[PetAnchor.neckCenter];
    final body = layout.bodyRect;

    final w = body.width * 0.55;
    final h = body.height * 0.12;

    final band = RRect.fromRectAndRadius(
      Rect.fromCenter(center: neck, width: w, height: h),
      Radius.circular(h * 0.55),
    );

    final fill = Paint()..color = paints.secondary.withValues(alpha: 0.92);
    final outline = _outline.paint(paints);

    canvas.drawRRect(band, fill);
    canvas.drawRRect(band, outline);

    final tail = Path()
      ..moveTo(neck.dx + w * 0.18, neck.dy + h * 0.35)
      ..lineTo(neck.dx + w * 0.33, neck.dy + h * 0.95)
      ..lineTo(neck.dx + w * 0.08, neck.dy + h * 0.95)
      ..close();

    canvas.drawPath(tail, fill);
    canvas.drawPath(tail, outline);
  }
}
