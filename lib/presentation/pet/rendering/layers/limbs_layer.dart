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
class LimbsLayer {
  final PathBuilders _paths;

  LimbsLayer(this._paths);

  void paintBack({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetAnimParams anim,
    required PawType pawType,
    required double limbLength,
    required double limbThickness,
  }) {
    final lift = sin(anim.bob * pi) * 0.006; // чуть меньше чем у front
    final w = (0.082 * limbThickness).clamp(0.060, 0.112);
    final h = (0.125 * limbLength).clamp(0.090, 0.170);

    final fill = Paint()..color = Color.lerp(paints.base, Colors.black, 0.05)!; // лёгкая глубина

    _drawOnePaw(
      canvas,
      layout.anchors[PetAnchor.leftBackPaw].translate(0, lift),
      w,
      h,
      fill,
      paints,
      pads: false,
    );
    _drawOnePaw(
      canvas,
      layout.anchors[PetAnchor.rightBackPaw].translate(0, lift),
      w,
      h,
      fill,
      paints,
      pads: false,
    );
  }

  void paintFront({
    required Canvas canvas,
    required PetLayoutData layout,
    required PetPaints paints,
    required PetAnimParams anim,
    required PawType pawType,
    required double limbLength,
    required double limbThickness,
  }) {
    final lift = sin(anim.bob * pi) * 0.010;
    final w = (0.095 * limbThickness).clamp(0.070, 0.125);
    final h = (0.150 * limbLength).clamp(0.105, 0.200);

    final fill = Paint()..color = Color.lerp(paints.base, paints.muzzle, 0.06)!; // очень мягко

    // правая (дальняя) — рисуем первой, но цвет тот же
    _drawOnePaw(
      canvas,
      layout.anchors[PetAnchor.rightFrontPaw].translate(0.0, lift + 0.006),
      w,
      h,
      fill,
      paints,
      pads: true,
    );

    // левая (ближняя)
    _drawOnePaw(
      canvas,
      layout.anchors[PetAnchor.leftFrontPaw].translate(0.0, lift),
      w,
      h,
      fill,
      paints,
      pads: true,
    );
  }

  void _drawOnePaw(
    Canvas canvas,
    Offset foot,
    double w,
    double h,
    Paint fill,
    PetPaints paints, {
    required bool pads,
  }) {
    final paw = _paths.pawPath(PawType.simple, foot, w, h);

    // drop-shadow: лапа впереди тела
    final dropShadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.06 + 0.08 * paints.shadowStrength)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);

    canvas.save();
    canvas.translate(0, 0.010);
    canvas.drawPath(paw, dropShadow);
    canvas.restore();

    // root shadow чтобы лапа "врастала" в тело
    final root = Offset(foot.dx, foot.dy - h * 0.70);
    final rootShadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.05 + 0.10 * paints.shadowStrength)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    canvas.drawOval(
      Rect.fromCenter(center: root.translate(0, 0.006), width: w * 1.35, height: h * 0.30),
      rootShadow,
    );

    // fill
    canvas.drawPath(paw, fill);

    // мягкий внутренний градиент (плюш)
    final b = paw.getBounds();
    final shade = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.04 + 0.08 * paints.highlightStrength),
          Colors.black.withValues(alpha: 0.03 + 0.08 * paints.shadowStrength),
        ],
      ).createShader(b);

    canvas.save();
    canvas.clipPath(paw);
    canvas.drawRect(b.inflate(0.02), shade);

    if (pads) {
      // подушечки лап (очень деликатно)
      final pad = Paint()
        ..color = Colors.black.withValues(alpha: 0.05 + 0.08 * paints.shadowStrength)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

      final main = Offset(foot.dx, foot.dy - h * 0.22);
      canvas.drawOval(Rect.fromCenter(center: main, width: w * 0.45, height: h * 0.22), pad);

      final toeY = foot.dy - h * 0.10;
      final dx = w * 0.22;
      canvas.drawCircle(Offset(foot.dx - dx, toeY), w * 0.11, pad);
      canvas.drawCircle(Offset(foot.dx, toeY), w * 0.10, pad);
      canvas.drawCircle(Offset(foot.dx + dx, toeY), w * 0.11, pad);
    }

    canvas.restore();
  }
}
