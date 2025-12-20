import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../geometry/head_geometry.dart";
import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";
import "../style/shading.dart";

@lazySingleton
class FxLayer {
  final PathBuilders _paths;
  final Shading _shading;
  final HeadGeometry _headGeo;

  FxLayer(this._paths, this._shading, this._headGeo);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
  }) {
    final bodyPath = _paths.bodyPath(dna.morphology.bodyShape, layout.bodyRect);

    final head = _headGeo.build(
      layout: layout,
      bodyShape: dna.morphology.bodyShape,
      earType: dna.morphology.earType,
      earSize: dna.morphology.earSize,
      earAngle: dna.morphology.earAngle,
    );

    // ✅ общий силуэт = body + head(ears already included)
    final silhouette = Path()
      ..addPath(bodyPath, Offset.zero)
      ..addPath(head.silhouette, Offset.zero);

    // bounds для shader'ов
    final b1 = bodyPath.getBounds();
    final b2 = head.silhouette.getBounds();
    final bounds = Rect.fromLTRB(
      (b1.left < b2.left) ? b1.left : b2.left,
      (b1.top < b2.top) ? b1.top : b2.top,
      (b1.right > b2.right) ? b1.right : b2.right,
      (b1.bottom > b2.bottom) ? b1.bottom : b2.bottom,
    );

    // Один plush-проход по всему силуэту — швы исчезают
    _shading.paintPlush(
      canvas: canvas,
      clipPath: silhouette,
      bounds: bounds,
      paints: paints,
      strength: 1.0,
    );

    // Дополнительный маленький "glint" (клипнут по silhouette, чтобы не было границы головы)
    final glint = Paint()
      ..color = Colors.white.withValues(
        alpha: (0.03 + 0.08 * paints.highlightStrength).clamp(0.03, 0.10),
      )
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    canvas.save();
    canvas.clipPath(silhouette);
    final c = layout.headRect.center.translate(
      -layout.headRect.width * 0.16,
      -layout.headRect.height * 0.18,
    );
    canvas.drawCircle(c, layout.headRect.shortestSide * 0.10, glint);
    canvas.restore();
  }
}
