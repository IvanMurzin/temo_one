import "dart:ui";

import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../anim/pet_anim_params.dart";
import "../model/pet_anchor.dart";
import "pet_anchors.dart";

class PetLayoutData {
  final Rect bodyRect;
  final Rect headRect;
  final double groundY;
  final PetAnchors anchors;

  const PetLayoutData({
    required this.bodyRect,
    required this.headRect,
    required this.groundY,
    required this.anchors,
  });
}

@lazySingleton
class PetLayout {
  const PetLayout();

  PetLayoutData compute({required PetDna dna, required PetAnimParams anim}) {
    final chub = dna.morphology.chubbiness.clamp(0.75, 1.35);
    final headScale = dna.morphology.headScale.clamp(0.95, 1.35);

    final breathK = lerpDouble(0.98, 1.06, anim.breath)!;

    final bodyW = 0.62 * chub;
    final bodyH = 0.70 * breathK;

    final bodyCenter = const Offset(0.0, 0.08);
    final bodyRect = Rect.fromCenter(center: bodyCenter, width: bodyW, height: bodyH);

    final headW = 0.52 * headScale;
    final headH = 0.46 * headScale;

    final headCenter = Offset(0.0, bodyRect.top + headH * 0.55);
    final headRect = Rect.fromCenter(center: headCenter, width: headW, height: headH);

    final groundY = bodyRect.bottom + 0.06;

    final anchors = PetAnchors({
      PetAnchor.headTop: Offset(headRect.center.dx, headRect.top),
      PetAnchor.headCenter: headRect.center,
      PetAnchor.faceCenter: headRect.center.translate(0, headRect.height * 0.05),
      PetAnchor.neckCenter: Offset(0, (headRect.bottom + bodyRect.top) * 0.5),

      PetAnchor.tailRoot: Offset(
        bodyRect.right - bodyRect.width * 0.08,
        bodyRect.center.dy + bodyRect.height * 0.10,
      ),

      PetAnchor.leftPaw: Offset(
        bodyRect.left + bodyRect.width * 0.22,
        bodyRect.bottom - bodyRect.height * 0.06,
      ),
      PetAnchor.rightPaw: Offset(
        bodyRect.right - bodyRect.width * 0.22,
        bodyRect.bottom - bodyRect.height * 0.06,
      ),

      PetAnchor.leftEarBase: Offset(
        headRect.left + headRect.width * 0.32,
        headRect.top + headRect.height * 0.18,
      ),
      PetAnchor.rightEarBase: Offset(
        headRect.right - headRect.width * 0.32,
        headRect.top + headRect.height * 0.18,
      ),
    });

    return PetLayoutData(
      bodyRect: bodyRect,
      headRect: headRect,
      groundY: groundY,
      anchors: anchors,
    );
  }
}
