import "dart:math";
import "dart:ui" show lerpDouble;

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../constants/rendering_constants.dart";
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
    required GameConfig config,
  }) {
    final threshold = config.thresholds.dirtinessRenderStart;
    if (dirtiness < threshold) return;

    final k = ((dirtiness - threshold) / RenderingConstants.dirtinessRange).clamp(0.0, 1.0);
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

    final bounds = silhouette.getBounds().inflate(RenderingConstants.dirtBoundsInflate);

    // Draw in layer to allow clearing muzzle area (BlendMode.clear)
    canvas.save();
    canvas.clipPath(silhouette);
    canvas.saveLayer(bounds, Paint());

    final rng = Random(dna.pattern.seedOffset ^ RenderingConstants.seedOffsetDirt);

    // Main dirt spots
    final spots = (RenderingConstants.dirtMinSpots + RenderingConstants.dirtSpotsMultiplier * k)
        .round()
        .clamp(RenderingConstants.dirtMinSpots.toInt(), RenderingConstants.dirtMaxSpots.toInt());

    final baseOpacity =
        (RenderingConstants.dirtBaseOpacity + RenderingConstants.dirtOpacityMultiplier * k).clamp(
          RenderingConstants.dirtBaseOpacity,
          RenderingConstants.dirtMaxOpacity,
        );
    final mud = Paint()
      ..color = Colors.black.withValues(alpha: baseOpacity)
      ..blendMode = BlendMode.multiply
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

    for (int i = 0; i < spots; i++) {
      final x = lerpDouble(bounds.left, bounds.right, rng.nextDouble())!;
      // Shift spots downward (dirt is more common at bottom)
      final yT =
          RenderingConstants.dirtYMin +
          RenderingConstants.dirtYMax *
              pow(rng.nextDouble(), RenderingConstants.dirtYDistributionPower);
      final y = lerpDouble(bounds.top, bounds.bottom, yT)!;

      final s = bounds.shortestSide;
      final r =
          s *
          (RenderingConstants.dirtSpotSizeMin +
              RenderingConstants.dirtSpotSizeMax * rng.nextDouble()) *
          (RenderingConstants.dirtSpotSizeKMin + RenderingConstants.dirtSpotSizeKMax * k);

      final blob = Path();
      // blob = multiple overlapping circles -> organic spot
      final n =
          RenderingConstants.dirtBlobCirclesMin +
          rng.nextInt(
            RenderingConstants.dirtBlobCirclesMax - RenderingConstants.dirtBlobCirclesMin + 1,
          );
      for (int j = 0; j < n; j++) {
        final a = rng.nextDouble() * pi * 2;
        final rr =
            r *
            (RenderingConstants.dirtBlobRadiusMin +
                RenderingConstants.dirtBlobRadiusMax * rng.nextDouble());
        final ox = cos(a) * r * RenderingConstants.dirtBlobOffsetX * rng.nextDouble();
        final oy = sin(a) * r * RenderingConstants.dirtBlobOffsetY * rng.nextDouble();
        blob.addOval(Rect.fromCircle(center: Offset(x + ox, y + oy), radius: rr));
      }

      canvas.drawPath(blob, mud);
    }

    // Small dirt speckles
    final specks =
        (RenderingConstants.dirtSpecklesMin + RenderingConstants.dirtSpecklesMultiplier * k)
            .round()
            .clamp(
              RenderingConstants.dirtSpecklesMin.toInt(),
              RenderingConstants.dirtSpecklesMax.toInt(),
            );
    final speckPaint = Paint()
      ..color = Colors.black.withValues(
        alpha:
            (RenderingConstants.dirtSpeckleOpacityMin +
                    RenderingConstants.dirtSpeckleOpacityMultiplier * k)
                .clamp(
                  RenderingConstants.dirtSpeckleOpacityMin,
                  RenderingConstants.dirtSpeckleOpacityMax,
                ),
      )
      ..blendMode = BlendMode.multiply;

    for (int i = 0; i < specks; i++) {
      final x = lerpDouble(bounds.left, bounds.right, rng.nextDouble())!;
      final yT =
          RenderingConstants.dirtSpeckleYMin +
          (RenderingConstants.dirtSpeckleYMax - RenderingConstants.dirtSpeckleYMin) *
              rng.nextDouble();
      final y = lerpDouble(bounds.top, bounds.bottom, yT)!;

      final rr =
          bounds.shortestSide *
          (RenderingConstants.dirtSpeckleSizeMin +
              RenderingConstants.dirtSpeckleSizeMax * rng.nextDouble()) *
          (RenderingConstants.dirtSpeckleSizeKMin +
              (RenderingConstants.dirtSpeckleSizeKMax - RenderingConstants.dirtSpeckleSizeKMin) *
                  k);
      canvas.drawCircle(Offset(x, y), rr, speckPaint);
    }

    // Keep muzzle readable: clear face area
    final faceRect = Rect.fromCenter(
      center: layout.headRect.center.translate(
        0,
        layout.headRect.height * RenderingConstants.dirtFaceClearVerticalOffset,
      ),
      width: layout.headRect.width * RenderingConstants.dirtFaceClearWidth,
      height: layout.headRect.height * RenderingConstants.dirtFaceClearHeight,
    );

    canvas.drawOval(faceRect, Paint()..blendMode = BlendMode.clear);

    canvas.restore(); // layer
    canvas.restore(); // clip
  }
}
