import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../anim/pet_anim_params.dart";
import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../model/pet_anchor.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class LimbsLayer {
  final PathBuilders _paths;

  LimbsLayer(this._paths);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetAnimParams anim,
    required PawType pawType,
    required double limbLength,
    required double limbThickness,
  }) {
    final l = layout.anchors[PetAnchor.leftPaw];
    final r = layout.anchors[PetAnchor.rightPaw];

    final w = (0.14 * limbThickness).clamp(0.10, 0.18);
    final h = (0.18 * limbLength).clamp(0.12, 0.24);

    final pawPaint = Paint()..color = paints.secondary.withValues(alpha: 0.92);

    final leftPaw = _paths.pawPath(pawType, l, w, h);
    final rightPaw = _paths.pawPath(pawType, r, w, h);

    canvas.drawPath(leftPaw, pawPaint);
    canvas.drawPath(rightPaw, pawPaint);

    final sh = Paint()
      ..color = Colors.black.withValues(alpha: 0.10 + 0.10 * paints.shadowStrength)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    canvas.drawOval(
      Rect.fromCenter(center: l.translate(0, h * 0.55), width: w * 1.05, height: h * 0.25),
      sh,
    );
    canvas.drawOval(
      Rect.fromCenter(center: r.translate(0, h * 0.55), width: w * 1.05, height: h * 0.25),
      sh,
    );
  }
}
