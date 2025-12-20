import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

import "../constants/rendering_constants.dart";

@lazySingleton
class PathBuilders {
  const PathBuilders();

  Path _eggBodyPath(
    Rect r, {
    double flatBottom = 0.10,
    double neckPinch = 0.10,
    double bottomWide = 0.14,
  }) {
    final w = r.width;
    final h = r.height;

    final cx = r.center.dx;
    final top = r.top;
    final bottom = r.bottom;
    final left = r.left;
    final right = r.right;

    // Flat bottom: raise floor line slightly and add soft bump in center
    final flatY = bottom - h * flatBottom;
    final floorBumpY = bottom; // small bump in center

    // Narrower at top (pinch), wider at bottom
    final topHalfW = w * (0.40 - neckPinch * 0.10).clamp(0.28, 0.42);
    final bottomHalfW = w * (0.48 + bottomWide * 0.25).clamp(0.45, 0.56);

    final p = Path();

    // Start at top center
    p.moveTo(cx, top);

    // Left side down (narrow neck -> wide sides)
    p.cubicTo(cx - topHalfW, top + h * 0.05, left, top + h * 0.38, cx - bottomHalfW, flatY);

    // Bottom: flat + slightly convex in center (to avoid brick-like appearance)
    p.quadraticBezierTo(cx, floorBumpY, cx + bottomHalfW, flatY);

    // Right side up
    p.cubicTo(right, top + h * 0.38, cx + topHalfW, top + h * 0.05, cx, top);

    // Small notch at top under head (neck notch)
    // Soft, not a hole: just light curvature in upper part
    p.quadraticBezierTo(cx, top + h * (0.05 + neckPinch * 0.06).clamp(0.05, 0.12), cx, top);

    p.close();
    return p;
  }

  Path _beanBodyPath(Rect r, {double flatBottom = 0.10}) {
    // Bean shape: egg + slight center of mass shift
    final shifted = r.shift(Offset(r.width * 0.03, 0));
    return _eggBodyPath(shifted, flatBottom: flatBottom, neckPinch: 0.14, bottomWide: 0.16);
  }

  Path bodyPath(BodyShape shape, Rect r) {
    switch (shape) {
      case BodyShape.egg:
        return _eggBodyPath(r, flatBottom: 0.11, neckPinch: 0.12, bottomWide: 0.16);

      case BodyShape.bean:
        return _beanBodyPath(r, flatBottom: 0.11);

      case BodyShape.bear:
        // More plush: less pinch, more width at bottom
        return _eggBodyPath(r, flatBottom: 0.10, neckPinch: 0.06, bottomWide: 0.20);

      case BodyShape.cat:
        // More compact and neat
        return _eggBodyPath(r, flatBottom: 0.10, neckPinch: 0.10, bottomWide: 0.10);

      case BodyShape.blob:
        // Blob is no longer a ball, use egg as default
        return _eggBodyPath(r, flatBottom: 0.12, neckPinch: 0.12, bottomWide: 0.14);
    }
  }

  Path headPath(BodyShape bodyShape, Rect headRect) {
    final radius = headRect.shortestSide * 0.48;
    return Path()..addRRect(RRect.fromRectAndRadius(headRect, Radius.circular(radius)));
  }

  Path _softEar(
    Offset base,
    double size, {
    required double sx,
    double heightK = 1.0,
    double widthK = 1.0,
  }) {
    final bw = 0.16 * size * widthK;
    final hh = 0.30 * size * heightK;
    final tip = Offset(base.dx + sx * 0.015 * size, base.dy - hh);

    final leftBase = Offset(base.dx - sx * bw * 0.55, base.dy + 0.02 * size);
    final rightBase = Offset(base.dx + sx * bw * 0.55, base.dy + 0.02 * size);

    final c1 = Offset(base.dx - sx * bw * 0.70, base.dy - hh * 0.35);
    final c2 = Offset(base.dx - sx * bw * 0.20, base.dy - hh * 0.95);
    final c3 = Offset(base.dx + sx * bw * 0.20, base.dy - hh * 0.95);
    final c4 = Offset(base.dx + sx * bw * 0.70, base.dy - hh * 0.35);

    final p = Path()
      ..moveTo(leftBase.dx, leftBase.dy)
      ..cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, tip.dx, tip.dy)
      ..cubicTo(c3.dx, c3.dy, c4.dx, c4.dy, rightBase.dx, rightBase.dy)
      ..quadraticBezierTo(base.dx, base.dy + 0.06 * size, leftBase.dx, leftBase.dy)
      ..close();

    return p;
  }

  Path earPath(EarType type, Offset base, double size, {bool flipX = false}) {
    final sx = flipX ? -1.0 : 1.0;

    switch (type) {
      case EarType.bunny:
        return _softEar(base, size, sx: sx, heightK: 1.35, widthK: 0.85);
      case EarType.leaf:
        return _softEar(base, size, sx: sx, heightK: 1.10, widthK: 0.95);
      case EarType.floppy:
        return _softEar(
          base.translate(sx * 0.03 * size, 0.02 * size),
          size,
          sx: sx,
          heightK: 0.95,
          widthK: 1.05,
        );
      case EarType.cat:
        return _softEar(base, size, sx: sx, heightK: 1.00, widthK: 1.05);
      case EarType.triangle:
        return _softEar(base, size, sx: sx, heightK: 0.95, widthK: 1.00);
    }
  }

  Path pawPath(PawType type, Offset foot, double w, double h) {
    // foot = floor point at center of paw (bottom)
    final cx = foot.dx;
    final bottomY = foot.dy;
    final topY = bottomY - h;

    final topW = w * RenderingConstants.pawTopWidthMultiplier; // narrower at top
    final botW = w * RenderingConstants.pawBottomWidthMultiplier; // wider at bottom
    final ankleY = bottomY - h * RenderingConstants.pawAnkleVerticalPosition;
    final sideMidY = bottomY - h * RenderingConstants.pawSideMidVerticalPosition;

    final p = Path();

    // Start at left top
    p.moveTo(cx - topW * 0.5, topY + h * RenderingConstants.pawTopStartOffset);

    // Left side down
    p.quadraticBezierTo(cx - botW * 0.62, sideMidY, cx - botW * 0.50, ankleY);

    // Bottom with soft toe bumps (3 bumps)
    p.quadraticBezierTo(
      cx - botW * 0.55,
      bottomY - h * RenderingConstants.pawBottomBumpOffset,
      cx - botW * RenderingConstants.pawToeBumpOffset,
      bottomY,
    );
    p.quadraticBezierTo(cx - botW * 0.10, bottomY - h * 0.02, cx, bottomY);
    p.quadraticBezierTo(
      cx + botW * 0.10,
      bottomY - h * 0.02,
      cx + botW * RenderingConstants.pawToeBumpOffset,
      bottomY,
    );
    p.quadraticBezierTo(
      cx + botW * 0.55,
      bottomY - h * RenderingConstants.pawBottomBumpOffset,
      cx + botW * 0.50,
      ankleY,
    );

    // Right side up
    p.quadraticBezierTo(
      cx + botW * 0.62,
      sideMidY,
      cx + topW * 0.5,
      topY + h * RenderingConstants.pawTopStartOffset,
    );

    // Top arc
    p.quadraticBezierTo(cx, topY - h * 0.02, cx - topW * 0.5, topY + h * 0.10);

    p.close();
    return p;
  }

  Path tailPath(TailType type, Offset root, double length, double curl) {
    if (type == TailType.none) return Path();

    final dir = type == TailType.curl ? 1.0 : 0.7;
    final dx = 0.18 * length * dir;
    final dy = -0.08 * length;

    final ctrl = root.translate(dx * (0.55 + 0.6 * curl), dy * (0.6 + 0.3 * curl));
    final tip = root.translate(dx * (1.0 + 0.8 * curl), dy * (1.0 + 0.3 * curl));

    final p = Path()
      ..moveTo(root.dx, root.dy)
      ..quadraticBezierTo(ctrl.dx, ctrl.dy, tip.dx, tip.dy);

    return p;
  }
}
