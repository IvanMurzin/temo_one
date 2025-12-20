import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";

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

    // плоский низ: поднимаем "линию пола" чуть вверх, и делаем мягкую выпуклость в центре
    final flatY = bottom - h * flatBottom;
    final floorBumpY = bottom; // небольшая выпуклость в центре

    // Уже сверху (pinch), шире снизу
    final topHalfW = w * (0.40 - neckPinch * 0.10).clamp(0.28, 0.42);
    final bottomHalfW = w * (0.48 + bottomWide * 0.25).clamp(0.45, 0.56);

    final p = Path();

    // Старт вверху по центру
    p.moveTo(cx, top);

    // Левая сторона вниз (узкая шея -> широкие бока)
    p.cubicTo(cx - topHalfW, top + h * 0.05, left, top + h * 0.38, cx - bottomHalfW, flatY);

    // Низ: плоский + чуть выпуклый по центру (чтобы не "кирпич")
    p.quadraticBezierTo(cx, floorBumpY, cx + bottomHalfW, flatY);

    // Правая сторона вверх
    p.cubicTo(right, top + h * 0.38, cx + topHalfW, top + h * 0.05, cx, top);

    // Небольшая "впадина" сверху под голову (neck notch)
    // Она мягкая, не дырка: просто легкая кривизна в верхней части
    p.quadraticBezierTo(cx, top + h * (0.05 + neckPinch * 0.06).clamp(0.05, 0.12), cx, top);

    p.close();
    return p;
  }

  Path _beanBodyPath(Rect r, {double flatBottom = 0.10}) {
    // "Фасолька": яйцо + небольшой сдвиг центра массы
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
        // более "плюшевый": меньше pinch, больше ширина снизу
        return _eggBodyPath(r, flatBottom: 0.10, neckPinch: 0.06, bottomWide: 0.20);

      case BodyShape.cat:
        // компактнее, аккуратнее
        return _eggBodyPath(r, flatBottom: 0.10, neckPinch: 0.10, bottomWide: 0.10);

      case BodyShape.blob:
        // blob больше не "мяч", используем egg как дефолт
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
    // foot = точка "пола" по центру лапы (низ)
    final cx = foot.dx;
    final bottomY = foot.dy;
    final topY = bottomY - h;

    final topW = w * 0.70; // уже сверху
    final botW = w * 1.00; // шире снизу
    final ankleY = bottomY - h * 0.62;
    final sideMidY = bottomY - h * 0.36;

    final p = Path();

    // старт слева сверху
    p.moveTo(cx - topW * 0.5, topY + h * 0.10);

    // левая сторона вниз
    p.quadraticBezierTo(cx - botW * 0.62, sideMidY, cx - botW * 0.50, ankleY);

    // низ с мягкими "пальчиками" (3 бугорка)
    p.quadraticBezierTo(cx - botW * 0.55, bottomY - h * 0.10, cx - botW * 0.24, bottomY);
    p.quadraticBezierTo(cx - botW * 0.10, bottomY - h * 0.02, cx, bottomY);
    p.quadraticBezierTo(cx + botW * 0.10, bottomY - h * 0.02, cx + botW * 0.24, bottomY);
    p.quadraticBezierTo(cx + botW * 0.55, bottomY - h * 0.10, cx + botW * 0.50, ankleY);

    // правая сторона вверх
    p.quadraticBezierTo(cx + botW * 0.62, sideMidY, cx + topW * 0.5, topY + h * 0.10);

    // верхняя дуга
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
