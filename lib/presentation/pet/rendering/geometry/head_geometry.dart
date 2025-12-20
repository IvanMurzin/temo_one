import "package:flutter/material.dart";
import "package:injectable/injectable.dart";

import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "../constants/rendering_constants.dart";
import "../layout/pet_layout.dart";
import "../model/pet_anchor.dart";
import "path_builders.dart";

class HeadGeometryData {
  final Path head;
  final Path leftEar;
  final Path rightEar;
  final Path silhouette;

  const HeadGeometryData({
    required this.head,
    required this.leftEar,
    required this.rightEar,
    required this.silhouette,
  });
}

@lazySingleton
class HeadGeometry {
  final PathBuilders paths;

  const HeadGeometry(this.paths);

  Path _rotateAround(Offset pivot, double angle, Path p) {
    final m = Matrix4.identity()
      // ignore: deprecated_member_use
      ..translate(pivot.dx, pivot.dy)
      // ignore: deprecated_member_use
      ..rotateZ(angle)
      // ignore: deprecated_member_use
      ..translate(-pivot.dx, -pivot.dy);
    return p.transform(m.storage);
  }

  HeadGeometryData build({
    required PetLayoutData layout,
    required BodyShape bodyShape,
    required EarType earType,
    required double earSize,
    required double earAngle,
  }) {
    final head = paths.headPath(bodyShape, layout.headRect);

    final leftBase = layout.anchors[PetAnchor.leftEarBase];
    final rightBase = layout.anchors[PetAnchor.rightEarBase];

    final sz = (RenderingConstants.earSizeMultiplier * earSize).clamp(
      RenderingConstants.earSizeMin,
      RenderingConstants.earSizeMax,
    );

    // IMPORTANT: ears outward, limit angle to prevent convergence
    final a = earAngle.abs().clamp(0.0, RenderingConstants.earAngleClamp);

    final rawLeft = paths.earPath(earType, leftBase, sz, flipX: false);
    final rawRight = paths.earPath(earType, rightBase, sz, flipX: true);

    final leftEar = _rotateAround(leftBase, -a, rawLeft);
    final rightEar = _rotateAround(rightBase, a, rawRight);

    final silhouette = Path()
      ..addPath(head, Offset.zero)
      ..addPath(leftEar, Offset.zero)
      ..addPath(rightEar, Offset.zero);

    return HeadGeometryData(
      head: head,
      leftEar: leftEar,
      rightEar: rightEar,
      silhouette: silhouette,
    );
  }
}
