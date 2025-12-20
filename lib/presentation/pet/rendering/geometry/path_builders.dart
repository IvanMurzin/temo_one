import "dart:math";

import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

@lazySingleton
class PathBuilders {
  const PathBuilders();

  Path bodyPath(BodyShape shape, Rect r) {
    switch (shape) {
      case BodyShape.egg:
        return Path()..addOval(r);
      case BodyShape.bean:
        return Path()..addRRect(
          RRect.fromRectAndRadius(
            r.shift(Offset(r.width * 0.03, 0)),
            Radius.circular(r.shortestSide * 0.35),
          ),
        );
      case BodyShape.cat:
        final rr = RRect.fromRectAndRadius(r, Radius.circular(r.shortestSide * 0.42));
        return Path()..addRRect(rr);
      case BodyShape.bear:
        final rr = RRect.fromRectAndRadius(r, Radius.circular(r.shortestSide * 0.48));
        return Path()..addRRect(rr);
      case BodyShape.blob:
        return Path()..addRRect(RRect.fromRectAndRadius(r, Radius.circular(r.shortestSide * 0.40)));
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

  Path pawPath(PawType type, Offset center, double w, double h) {
    final rect = Rect.fromCenter(center: center, width: w, height: h);
    switch (type) {
      case PawType.toes:
        final p = Path()
          ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(min(w, h) * 0.45)));
        p.addOval(
          Rect.fromCircle(center: center.translate(-w * 0.25, -h * 0.25), radius: min(w, h) * 0.16),
        );
        p.addOval(
          Rect.fromCircle(center: center.translate(0, -h * 0.28), radius: min(w, h) * 0.16),
        );
        p.addOval(
          Rect.fromCircle(center: center.translate(w * 0.25, -h * 0.25), radius: min(w, h) * 0.16),
        );
        return p;

      case PawType.bear:
        return Path()..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(min(w, h) * 0.50)));

      case PawType.simple:
        return Path()..addOval(rect);
    }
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
