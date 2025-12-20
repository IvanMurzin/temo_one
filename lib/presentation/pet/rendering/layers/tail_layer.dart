import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../model/pet_anchor.dart";
import "../style/outline.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class TailLayer {
  final PathBuilders _paths;
  final Outline _outline;

  TailLayer(this._paths, this._outline);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required TailType tailType,
    required double tailLength,
    required double tailCurl,
  }) {
    if (tailType == TailType.none) return;

    final root = layout.anchors[PetAnchor.tailRoot];
    final centerline = _paths.tailPath(
      tailType,
      root,
      tailLength.clamp(0.6, 1.7),
      tailCurl.clamp(0.0, 1.0),
    );

    final strokeW = switch (tailType) {
      TailType.fluffy => 0.060,
      TailType.long => 0.040,
      TailType.curl => 0.045,
      TailType.short => 0.045,
      TailType.none => 0.0,
    };

    final outlineW = _outline.strokeWidth(paints);
    final under = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW + outlineW * 1.10
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = Colors.black.withValues(
        alpha: (0.10 + 0.28 * paints.outlineStrength).clamp(0.10, 0.40),
      );
    canvas.drawPath(centerline, under);

    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = paints.secondary.withValues(alpha: 0.95);
    canvas.drawPath(centerline, p);

    final h = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeW * 0.55
      ..strokeCap = StrokeCap.round
      ..color = Colors.white.withValues(alpha: 0.08 + 0.10 * paints.highlightStrength);
    canvas.drawPath(centerline, h);
  }
}
