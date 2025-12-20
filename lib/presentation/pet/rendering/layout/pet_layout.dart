import "dart:ui";

import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../anim/pet_anim_params.dart";
import "../constants/rendering_constants.dart";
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
    final chub = dna.morphology.chubbiness.clamp(
      RenderingConstants.chubbinessMin,
      RenderingConstants.chubbinessMax,
    );
    final headScale = dna.morphology.headScale.clamp(
      RenderingConstants.headScaleMin,
      RenderingConstants.headScaleMax,
    );
    final breathK = lerpDouble(
      RenderingConstants.breathMin,
      RenderingConstants.breathMax,
      anim.breath,
    )!;

    // Body dimensions: slightly taller and narrower at top
    final bodyW = RenderingConstants.bodyWidthBase * chub;
    final bodyH = RenderingConstants.bodyHeightBase * breathK;

    // Lower center to make pet "stand" on ground
    final bodyCenter = RenderingConstants.bodyCenterOffset;
    final bodyRect = Rect.fromCenter(center: bodyCenter, width: bodyW, height: bodyH);

    // Head positioned lower to body for natural neck appearance
    final headW = RenderingConstants.headWidthBase * headScale;
    final headH = RenderingConstants.headHeightBase * headScale;
    final headCenter = Offset(0.0, bodyRect.top + headH * RenderingConstants.headCenterOffsetY);
    final headRect = Rect.fromCenter(center: headCenter, width: headW, height: headH);

    // Ground position (body is taller now)
    final groundY = bodyRect.bottom + RenderingConstants.groundYOffset;

    // Front paws: symmetry left + k, right - k
    final frontK = RenderingConstants.frontPawHorizontalK;
    final backK = RenderingConstants.backPawHorizontalK;

    final anchors = PetAnchors({
      PetAnchor.headTop: Offset(headRect.center.dx, headRect.top),
      PetAnchor.headCenter: headRect.center,
      PetAnchor.faceCenter: headRect.center.translate(
        0,
        headRect.height * RenderingConstants.faceCenterVerticalOffset,
      ),
      PetAnchor.neckCenter: Offset(0, (headRect.bottom + bodyRect.top) * 0.5),

      PetAnchor.tailRoot: Offset(
        bodyRect.right - bodyRect.width * 0.08,
        bodyRect.center.dy + bodyRect.height * 0.10,
      ),

      PetAnchor.leftPaw: Offset(
        bodyRect.left + bodyRect.width * RenderingConstants.oldPawHorizontalOffset,
        bodyRect.bottom - bodyRect.height * RenderingConstants.oldPawVerticalOffset.abs(),
      ),
      PetAnchor.rightPaw: Offset(
        bodyRect.right - bodyRect.width * RenderingConstants.oldPawHorizontalOffset,
        bodyRect.bottom - bodyRect.height * RenderingConstants.oldPawVerticalOffset.abs(),
      ),

      PetAnchor.leftFrontPaw: Offset(
        bodyRect.left + bodyRect.width * frontK,
        bodyRect.bottom - bodyRect.height * RenderingConstants.frontPawVerticalOffset.abs(),
      ),
      PetAnchor.rightFrontPaw: Offset(
        bodyRect.right - bodyRect.width * frontK,
        bodyRect.bottom - bodyRect.height * RenderingConstants.frontPawVerticalOffset.abs(),
      ),

      PetAnchor.leftBackPaw: Offset(
        bodyRect.left + bodyRect.width * backK,
        bodyRect.bottom - bodyRect.height * RenderingConstants.backPawVerticalOffset.abs(),
      ),
      PetAnchor.rightBackPaw: Offset(
        bodyRect.right - bodyRect.width * backK,
        bodyRect.bottom - bodyRect.height * RenderingConstants.backPawVerticalOffset.abs(),
      ),

      PetAnchor.leftEarBase: Offset(
        headRect.left + headRect.width * RenderingConstants.earBaseHorizontalOffset,
        headRect.top + headRect.height * RenderingConstants.earBaseVerticalOffset,
      ),
      PetAnchor.rightEarBase: Offset(
        headRect.right - headRect.width * RenderingConstants.earBaseHorizontalOffset,
        headRect.top + headRect.height * RenderingConstants.earBaseVerticalOffset,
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
