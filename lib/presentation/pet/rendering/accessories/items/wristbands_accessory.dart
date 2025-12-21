import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../../anim/pet_anim_params.dart";
import "../../layout/pet_layout.dart";
import "../../model/pet_anchor.dart";
import "../../style/pet_paint_factory.dart";
import "../accessory.dart";

@lazySingleton
class WristbandsAccessory implements Accessory {
  @override
  CosmeticSlot get slot => CosmeticSlot.paws;

  @override
  String get id => "paws.wristbands";

  @override
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required PetAnimParams anim,
  }) {
    final lf = layout.anchors[PetAnchor.leftFrontPaw];
    final rf = layout.anchors[PetAnchor.rightFrontPaw];

    // размеры приблизительно под твои paw sizes
    final body = layout.bodyRect;
    final bandW = body.width * 0.18;
    final bandH = body.height * 0.055;

    // "запястье" чуть выше пола лапы
    Offset wrist(Offset foot) => foot.translate(0, -body.height * 0.10 + (-0.002 * anim.breath));

    final fill = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(paints.accent, Colors.white, 0.18)!.withValues(alpha: 0.98),
          Color.lerp(paints.accent, Colors.black, 0.10)!.withValues(alpha: 0.98),
        ],
      ).createShader(Rect.fromLTWH(0, 0, bandW * 2, bandH * 2));

    final shadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.10 + 0.10 * paints.shadowStrength)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    void one(Offset c) {
      final r = RRect.fromRectAndRadius(
        Rect.fromCenter(center: c, width: bandW, height: bandH),
        Radius.circular(bandH * 0.55),
      );

      canvas.drawRRect(r.shift(const Offset(0.004, 0.010)), shadow);
      canvas.drawRRect(r, fill);

      // маленькая "бляшка"
      final badge = Paint()
        ..color = Colors.white.withValues(alpha: 0.10 + 0.12 * paints.highlightStrength)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

      canvas.drawCircle(c.translate(bandW * 0.22, 0), bandH * 0.22, badge);
    }

    one(wrist(lf));
    one(wrist(rf));
  }
}


