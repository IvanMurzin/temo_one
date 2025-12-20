import "dart:math";
import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../anim/pet_anim_params.dart";
import "../geometry/path_builders.dart";
import "../layout/pet_layout.dart";
import "../model/pet_anchor.dart";
import "../style/pet_paint_factory.dart";

@lazySingleton
class PawDetailsLayer {
  final PathBuilders _paths;

  PawDetailsLayer(this._paths);

  void paintFront({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetAnimParams anim,
    required PetDna dna,
  }) {
    final lift = sin(anim.bob * pi) * 0.010;

    final w = (0.110 * dna.morphology.limbThickness).clamp(0.080, 0.140);
    final h = (0.150 * dna.morphology.limbLength).clamp(0.105, 0.200);

    // построим те же пути, что и в LimbsLayer (с теми же смещениями)
    final leftFoot = layout.anchors[PetAnchor.leftFrontPaw].translate(0.0, lift);
    final rightFoot = layout.anchors[PetAnchor.rightFrontPaw].translate(0.0, lift + 0.006);

    final leftPaw = _paths.pawPath(dna.morphology.pawType, leftFoot, w, h);
    final rightPaw = _paths.pawPath(dna.morphology.pawType, rightFoot, w, h);

    _detailOne(canvas, leftPaw, leftFoot, w, h, paints, isFrontMost: true);
    _detailOne(canvas, rightPaw, rightFoot, w, h, paints, isFrontMost: false);
  }

  void _detailOne(
    Canvas canvas,
    Path paw,
    Offset foot,
    double w,
    double h,
    PetPaints paints, {
    required bool isFrontMost,
  }) {
    // 1) Внутренний "контур" (не outline!) — только внутри лапы
    final innerStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.010
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = Colors.black.withValues(alpha: isFrontMost ? 0.10 : 0.12)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

    canvas.save();
    canvas.clipPath(paw);
    canvas.drawPath(paw, innerStroke);
    canvas.restore();

    // 2) "Складка" у запястья (мягкая дуга)
    final crease = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.008
      ..strokeCap = StrokeCap.round
      ..color = Colors.black.withValues(alpha: 0.08 + 0.06 * paints.shadowStrength);

    final y = foot.dy - h * 0.68;
    final x0 = foot.dx - w * 0.32;
    final x1 = foot.dx + w * 0.32;

    final creasePath = Path()
      ..moveTo(x0, y)
      ..quadraticBezierTo(foot.dx, y + h * 0.05, x1, y);

    canvas.save();
    canvas.clipPath(paw);
    canvas.drawPath(creasePath, crease);
    canvas.restore();

    // 3) Пальчики (3 маленькие дуги снизу)
    final toes = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.007
      ..strokeCap = StrokeCap.round
      ..color = Colors.black.withValues(alpha: 0.07 + 0.05 * paints.shadowStrength);

    final toeY = foot.dy - h * 0.05;
    void toeArc(double dx, double ww) {
      final p = Path()
        ..moveTo(foot.dx + dx - ww, toeY)
        ..quadraticBezierTo(foot.dx + dx, toeY + h * 0.04, foot.dx + dx + ww, toeY);
      canvas.drawPath(p, toes);
    }

    canvas.save();
    canvas.clipPath(paw);
    toeArc(-w * 0.20, w * 0.09);
    toeArc(0.0, w * 0.085);
    toeArc(w * 0.20, w * 0.09);
    canvas.restore();
  }

  void paintSeparator({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetDna dna,
  }) {
    final c = layout.bodyRect.bottomCenter.translate(0, -layout.bodyRect.height * 0.02);

    final p = Paint()
      ..color = Colors.black.withValues(alpha: 0.04 + 0.05 * paints.shadowStrength)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    // мягкая "щель" между лапами
    canvas.drawOval(
      Rect.fromCenter(
        center: c,
        width: layout.bodyRect.width * 0.18,
        height: layout.bodyRect.height * 0.06,
      ),
      p,
    );
  }
}
