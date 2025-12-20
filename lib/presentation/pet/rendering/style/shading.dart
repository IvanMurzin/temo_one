import "package:flutter/material.dart";
import "package:injectable/injectable.dart";
import "pet_paint_factory.dart";

@lazySingleton
class Shading {
  const Shading();

  void paintPlush({
    required Canvas canvas,
    required Path clipPath,
    required Rect bounds,
    required PetPaints paints,
    required double strength,
  }) {
    final s = strength.clamp(0.0, 1.0);

    canvas.save();
    canvas.clipPath(clipPath);

    final bottomShade = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          Colors.black.withValues(
            alpha: (0.04 + 0.10 * paints.shadowStrength * s).clamp(0.04, 0.14),
          ),
        ],
      ).createShader(bounds);
    canvas.drawRect(bounds, bottomShade);

    final vignette = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.15, -0.20),
        radius: 0.95,
        colors: [
          Colors.transparent,
          Colors.black.withValues(
            alpha: (0.04 + 0.08 * paints.shadowStrength * s).clamp(0.04, 0.12),
          ),
        ],
        stops: const [0.55, 1.0],
      ).createShader(bounds);
    canvas.drawRect(bounds, vignette);

    final highlight = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.45, -0.45),
        radius: 0.85,
        colors: [
          Colors.white.withValues(
            alpha: (0.04 + 0.14 * paints.highlightStrength * s).clamp(0.04, 0.18),
          ),
          Colors.transparent,
        ],
        stops: const [0.0, 0.75],
      ).createShader(bounds);
    canvas.drawRect(bounds, highlight);

    canvas.restore();
  }

  void paintContactShadowBetweenHeadAndBody({
    required Canvas canvas,
    required Rect headRect,
    required Rect bodyRect,
    required PetPaints paints,
  }) {
    final y = (headRect.bottom + bodyRect.top) * 0.5;
    final center = Offset(0, y);
    final w = (headRect.width * 0.55).clamp(0.18, 0.65);
    final h = (bodyRect.height * 0.10).clamp(0.04, 0.12);

    final p = Paint()
      ..color = Colors.black.withValues(
        alpha: (0.06 + 0.14 * paints.shadowStrength).clamp(0.06, 0.20),
      )
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    canvas.drawOval(Rect.fromCenter(center: center, width: w, height: h), p);
  }
}
