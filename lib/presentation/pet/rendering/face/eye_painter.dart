import "dart:math";
import "dart:ui" show lerpDouble;

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../anim/pet_anim_params.dart";
import "../layout/pet_layout.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class EyePainter {
  void paint({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetAnimParams anim,
    required PetFaceDna face,
  }) {
    final head = layout.headRect;

    final baseY = head.center.dy - head.height * 0.06;
    final spacing = (head.width * 0.18) * face.eyeSpacing.clamp(0.80, 1.25);
    final tilt = face.eyeTilt.clamp(-0.6, 0.6);

    final left = Offset(head.center.dx - spacing, baseY);
    final right = Offset(head.center.dx + spacing, baseY);

    final eyeW = head.width * (0.12 + 0.05 * face.eyeSize.clamp(0.7, 1.4));
    final eyeHBase = head.height * (0.10 + 0.05 * face.eyeSize.clamp(0.7, 1.4));

    final blinkK = lerpDouble(1.0, 0.10, _smoothstep(anim.blink))!;
    final eyeH = max(eyeHBase * blinkK, head.height * 0.012);

    final sclera = Paint()..color = paints.sclera.withValues(alpha: 0.98);
    final pupil = Paint()..color = paints.pupil.withValues(alpha: 0.78);

    _drawEye(
      canvas: canvas,
      center: left,
      w: eyeW,
      h: eyeH,
      type: face.eyeType,
      tilt: tilt,
      sclera: sclera,
      pupil: pupil,
      sparkle: paints.highlightStrength,
      blinkK: blinkK,
    );

    _drawEye(
      canvas: canvas,
      center: right,
      w: eyeW,
      h: eyeH,
      type: face.eyeType,
      tilt: -tilt,
      sclera: sclera,
      pupil: pupil,
      sparkle: paints.highlightStrength,
      blinkK: blinkK,
    );
  }

  void _drawEye({
    required Canvas canvas,
    required Offset center,
    required double w,
    required double h,
    required EyeType type,
    required double tilt,
    required Paint sclera,
    required Paint pupil,
    required double sparkle,
    required double blinkK,
  }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(tilt);
    canvas.translate(-center.dx, -center.dy);

    Rect rect;
    switch (type) {
      case EyeType.oval:
        rect = Rect.fromCenter(center: center, width: w * 1.05, height: h * 1.15);
        break;
      case EyeType.sleepy:
        rect = Rect.fromCenter(center: center, width: w * 1.10, height: h * 0.95);
        break;
      case EyeType.sparkle:
        rect = Rect.fromCenter(center: center, width: w * 1.00, height: h * 1.10);
        break;
      case EyeType.round:
        rect = Rect.fromCenter(center: center, width: w, height: h);
        break;
    }

    final rr = RRect.fromRectAndRadius(rect, Radius.circular(min(rect.width, rect.height) * 0.45));
    canvas.drawRRect(rr, sclera);

    if (blinkK > 0.22) {
      final pr = min(rect.width, rect.height) * 0.22;
      final pupilCenter = center.translate(rect.width * 0.10, rect.height * 0.05);
      canvas.drawCircle(pupilCenter, pr, pupil);

      if (type == EyeType.sparkle) {
        final sp = Paint()..color = Colors.white.withValues(alpha: 0.35 + 0.30 * sparkle);
        canvas.drawCircle(pupilCenter.translate(-pr * 0.40, -pr * 0.55), pr * 0.55, sp);
        canvas.drawCircle(pupilCenter.translate(pr * 0.20, -pr * 0.15), pr * 0.22, sp);
      }
    } else if (type == EyeType.sleepy) {
      final lid = Paint()
        ..color = Colors.black.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.010
        ..strokeCap = StrokeCap.round;
      final y = rect.center.dy;
      canvas.drawLine(
        Offset(rect.left + rect.width * 0.10, y),
        Offset(rect.right - rect.width * 0.10, y),
        lid,
      );
    }

    canvas.restore();
  }

  double _smoothstep(double x) {
    final t = x.clamp(0.0, 1.0);
    return t * t * (3 - 2 * t);
  }
}
