import "dart:math";
import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../anim/pet_anim_params.dart";
import "../constants/rendering_constants.dart";
import "../geometry/bezier_utils.dart";
import "../layout/pet_layout.dart";
import "../model/pet_anchor.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class TailLayer {
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required TailType tailType,
    required double tailLength,
    required double tailCurl,
    required int seed,
    required PetAnimParams anim,
  }) {
    if (tailType == TailType.none) return;

    final root = layout.anchors[PetAnchor.tailRoot];

    // --- animation (unique per pet) ---
    final phase = (seed % 997) / 997.0 * pi * 2;
    final t = anim.idleT * pi * 2;

    final ampBase = switch (tailType) {
      TailType.fluffy => 0.34,
      TailType.long => 0.30,
      TailType.curl => 0.28,
      TailType.short => 0.24,
      TailType.none => 0.0,
    };

    final curl = tailCurl.clamp(0.0, 1.0);
    final wag = sin(t + phase) * ampBase * (0.55 + 0.45 * curl);

    // Tip flick (faster, small)
    final flick = sin(t * 2.2 + phase * 1.7) * 0.10 * (0.35 + 0.65 * curl);

    final len = tailLength.clamp(0.6, 1.7);
    final baseDir = rotate(const Offset(1.0, -0.22), wag);
    final curlDir = rotate(Offset(1.0, -0.45 - 0.25 * curl), wag + 0.35 * curl);

    // Bezier control points (normalized space)
    // Scale factors tuned to normalized coordinate system (min(size))
    final p0 = root;

    final p1 = root + baseDir * (0.12 * len);
    final p2 = root + curlDir * (0.22 * len) + Offset(0, -0.03 * curl);

    // Tip with extra flick
    final p3 =
        root +
        rotate(const Offset(1.0, -0.36), wag + flick) * (0.28 * len) +
        Offset(0, -0.02 * curl);

    // Build tapered mesh from centerline
    final baseW = switch (tailType) {
      TailType.fluffy => RenderingConstants.tailBaseWidthFluffy,
      TailType.long => RenderingConstants.tailBaseWidthLong,
      TailType.curl => RenderingConstants.tailBaseWidthCurl,
      TailType.short => RenderingConstants.tailBaseWidthShort,
      TailType.none => 0.0,
    };

    final breathW = (0.90 + 0.15 * anim.breath).clamp(0.90, 1.05);
    final w0 = baseW * breathW;
    final wTip =
        w0 *
        (RenderingConstants.tailTipWidthBase +
            RenderingConstants.tailTipWidthMultiplier * (1.0 - curl));

    // More points => smoother
    const n = 20;

    final leftPts = <Offset>[];
    final rightPts = <Offset>[];

    for (int i = 0; i <= n; i++) {
      final u = i / n;
      final p = cubicBezier(p0, p1, p2, p3, u);
      final d = cubicBezierDeriv(p0, p1, p2, p3, u);
      final tan = norm(d);
      final nrm = normalLeft(tan);

      // Taper curve: thick at root, thin at tip, smooth
      final k = pow(smoothstep(u), RenderingConstants.tailTaperExponent).toDouble();
      final w = (w0 * (1.0 - k) + wTip * k);

      leftPts.add(p + nrm * w);
      rightPts.add(p - nrm * w);
    }

    final tailPath = Path()..moveTo(leftPts.first.dx, leftPts.first.dy);
    for (final p in leftPts.skip(1)) {
      tailPath.lineTo(p.dx, p.dy);
    }
    for (final p in rightPts.reversed) {
      tailPath.lineTo(p.dx, p.dy);
    }
    tailPath.close();

    // --- draw ---
    // root shadow to blend into body (prevents "sticker")
    final rootShadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.10 + 0.10 * paints.shadowStrength)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    canvas.drawOval(
      Rect.fromCenter(center: root.translate(-0.008, 0.010), width: w0 * 1.6, height: w0 * 0.95),
      rootShadow,
    );

    // fill
    final fill = Paint()..color = paints.secondary.withValues(alpha: 0.98);
    canvas.drawPath(tailPath, fill);

    // subtle shading inside tail (plush feel)
    final bounds = tailPath.getBounds();
    final shade = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.04 + 0.10 * paints.highlightStrength),
          Colors.black.withValues(alpha: 0.05 + 0.10 * paints.shadowStrength),
        ],
      ).createShader(bounds);

    canvas.save();
    canvas.clipPath(tailPath);
    canvas.drawRect(bounds.inflate(0.02), shade);
    canvas.restore();

    // highlight stroke along "top" edge (left side points)
    final hl = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.008
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = Colors.white.withValues(alpha: 0.06 + 0.10 * paints.highlightStrength);

    final hlPath = Path()..moveTo(leftPts.first.dx, leftPts.first.dy);
    for (int i = 1; i < leftPts.length; i++) {
      // only draw highlight on first 70% to avoid tip looking "wet"
      final u = i / (leftPts.length - 1);
      if (u > 0.70) break;
      hlPath.lineTo(leftPts[i].dx, leftPts[i].dy);
    }
    canvas.drawPath(hlPath, hl);

    // fluffy tip tuft (optional)
    if (tailType == TailType.fluffy) {
      final tip = cubicBezier(p0, p1, p2, p3, 1.0);
      final tuft = Paint()..color = paints.secondary.withValues(alpha: 0.98);
      canvas.drawCircle(tip, wTip * 1.35, tuft);
    }
  }
}
