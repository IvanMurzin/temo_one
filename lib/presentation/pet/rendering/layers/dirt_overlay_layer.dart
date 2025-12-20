import "dart:math";

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "dart:ui" show lerpDouble;

import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../geometry/head_geometry.dart";
import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class DirtOverlayLayer {
  final PathBuilders _paths;
  final HeadGeometry _headGeo;

  DirtOverlayLayer(this._paths, this._headGeo);

  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
    required int dirtiness, // 0..100
  }) {
    if (dirtiness < 35) return; // порог — ниже почти не видно и не нужно

    final k = ((dirtiness - 35) / 65).clamp(0.0, 1.0); // 0..1
    final bodyPath = _paths.bodyPath(dna.morphology.bodyShape, layout.bodyRect);
    final head = _headGeo.build(
      layout: layout,
      bodyShape: dna.morphology.bodyShape,
      earType: dna.morphology.earType,
      earSize: dna.morphology.earSize,
      earAngle: dna.morphology.earAngle,
    );

    final silhouette = Path()
      ..addPath(bodyPath, Offset.zero)
      ..addPath(head.silhouette, Offset.zero);

    final bounds = silhouette.getBounds().inflate(0.02);

    // Рисуем в layer, чтобы можно было "очистить" мордочку (BlendMode.clear)
    canvas.save();
    canvas.clipPath(silhouette);
    canvas.saveLayer(bounds, Paint());

    final rng = Random(dna.pattern.seedOffset ^ 0xD17D17);

    // Основная грязь (пятна)
    final spots = (3 + 14 * k).round().clamp(3, 18);

    final baseOpacity = (0.06 + 0.10 * k).clamp(0.06, 0.16);
    final mud = Paint()
      ..color = Colors.black.withValues(alpha: baseOpacity)
      ..blendMode = BlendMode.multiply
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

    for (int i = 0; i < spots; i++) {
      final x = lerpDouble(bounds.left, bounds.right, rng.nextDouble())!;
      // Смещаем пятна вниз (грязь чаще снизу)
      final yT = 0.30 + 0.70 * pow(rng.nextDouble(), 0.55);
      final y = lerpDouble(bounds.top, bounds.bottom, yT)!;

      final s = bounds.shortestSide;
      final r = s * (0.018 + 0.040 * rng.nextDouble()) * (0.65 + 0.75 * k);

      final blob = Path();
      // blob = несколько перекрывающихся кружков -> органичное пятно
      final n = 4 + rng.nextInt(4); // 4..7
      for (int j = 0; j < n; j++) {
        final a = rng.nextDouble() * pi * 2;
        final rr = r * (0.55 + 0.55 * rng.nextDouble());
        final ox = cos(a) * r * 0.55 * rng.nextDouble();
        final oy = sin(a) * r * 0.45 * rng.nextDouble();
        blob.addOval(Rect.fromCircle(center: Offset(x + ox, y + oy), radius: rr));
      }

      canvas.drawPath(blob, mud);
    }

    // Мелкие точки-грязь (speckles)
    final specks = (12 + 28 * k).round().clamp(12, 40);
    final speckPaint = Paint()
      ..color = Colors.black.withValues(alpha: (0.04 + 0.06 * k).clamp(0.04, 0.10))
      ..blendMode = BlendMode.multiply;

    for (int i = 0; i < specks; i++) {
      final x = lerpDouble(bounds.left, bounds.right, rng.nextDouble())!;
      final yT = 0.35 + 0.65 * rng.nextDouble();
      final y = lerpDouble(bounds.top, bounds.bottom, yT)!;

      final rr = bounds.shortestSide * (0.004 + 0.007 * rng.nextDouble()) * (0.7 + 0.6 * k);
      canvas.drawCircle(Offset(x, y), rr, speckPaint);
    }

    // Оставим мордочку читаемой: "очищаем" область лица
    final faceRect = Rect.fromCenter(
      center: layout.headRect.center.translate(0, layout.headRect.height * 0.06),
      width: layout.headRect.width * 0.62,
      height: layout.headRect.height * 0.55,
    );

    canvas.drawOval(faceRect, Paint()..blendMode = BlendMode.clear);

    canvas.restore(); // layer
    canvas.restore(); // clip
  }
}

