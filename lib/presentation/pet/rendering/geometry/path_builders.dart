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

  Path earPath(EarType type, Offset base, double size, {bool flipX = false}) {
    final sx = flipX ? -1.0 : 1.0;

    switch (type) {
      case EarType.triangle:
        return Path()
          ..moveTo(base.dx + sx * (-0.06 * size), base.dy + 0.04 * size)
          ..lineTo(base.dx, base.dy + (-0.12 * size))
          ..lineTo(base.dx + sx * (0.06 * size), base.dy + 0.04 * size)
          ..close();

      case EarType.leaf:
        return Path()..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: base.translate(0, -0.07 * size),
              width: 0.10 * size,
              height: 0.20 * size,
            ),
            Radius.circular(0.06 * size),
          ),
        );

      case EarType.bunny:
        return Path()..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: base.translate(0, -0.12 * size),
              width: 0.08 * size,
              height: 0.30 * size,
            ),
            Radius.circular(0.06 * size),
          ),
        );

      case EarType.cat:
        return Path()
          ..moveTo(base.dx + sx * (-0.07 * size), base.dy + 0.05 * size)
          ..lineTo(base.dx + sx * (-0.01 * size), base.dy + (-0.13 * size))
          ..lineTo(base.dx + sx * (0.07 * size), base.dy + 0.05 * size)
          ..close();

      case EarType.floppy:
        final rect = Rect.fromCenter(
          center: base.translate(sx * (0.02 * size), -0.06 * size),
          width: 0.12 * size,
          height: 0.22 * size,
        );
        return Path()..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(0.08 * size)));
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
