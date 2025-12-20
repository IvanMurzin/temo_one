import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../geometry/head_geometry.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class EarInnerLayer {
  final HeadGeometry _geo;

  EarInnerLayer(this._geo);

  Path _shrinkAroundBounds(Path p, double k) {
    final b = p.getBounds();
    final m = Matrix4.identity()
      // ignore: deprecated_member_use
      ..translate(b.center.dx, b.center.dy)
      // ignore: deprecated_member_use
      ..scale(k, k)
      // ignore: deprecated_member_use
      ..translate(-b.center.dx, -b.center.dy);
    return p.transform(m.storage);
  }

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
  }) {
    // Получаем актуальную геометрию ушей (ровно как у головы)
    final g = _geo.build(
      layout: layout,
      bodyShape: dna.morphology.bodyShape,
      earType: dna.morphology.earType,
      earSize: dna.morphology.earSize,
      earAngle: dna.morphology.earAngle,
    );

    // Внутренность уха: очень мягко, чтобы не читалось как "наклейка"
    final innerColor = Color.lerp(
      paints.accent,
      paints.muzzle,
      0.35,
    )!.withValues(alpha: 0.10 + 0.10 * paints.highlightStrength);

    final innerPaint = Paint()
      ..color = innerColor
      ..blendMode = BlendMode.srcATop
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    // Левое ухо: клип по уху, рисуем shrink-версию
    canvas.save();
    canvas.clipPath(g.leftEar);
    canvas.drawPath(_shrinkAroundBounds(g.leftEar, 0.78), innerPaint);
    canvas.restore();

    // Правое
    canvas.save();
    canvas.clipPath(g.rightEar);
    canvas.drawPath(_shrinkAroundBounds(g.rightEar, 0.78), innerPaint);
    canvas.restore();

    // Маленький "rim highlight" сверху (тонко, красиво)
    final rim = Paint()
      ..color = Colors.white.withValues(alpha: 0.05 + 0.06 * paints.highlightStrength)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.008
      ..strokeCap = StrokeCap.round;

    // Рисуем по shrink-контурy, но очень деликатно
    canvas.drawPath(_shrinkAroundBounds(g.leftEar, 0.82), rim);
    canvas.drawPath(_shrinkAroundBounds(g.rightEar, 0.82), rim);
  }
}
