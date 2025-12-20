import "dart:math";
import "package:flutter/material.dart";

Offset cubicBezier(Offset p0, Offset p1, Offset p2, Offset p3, double t) {
  final u = 1.0 - t;
  final tt = t * t;
  final uu = u * u;
  final uuu = uu * u;
  final ttt = tt * t;

  return Offset(
    uuu * p0.dx + 3 * uu * t * p1.dx + 3 * u * tt * p2.dx + ttt * p3.dx,
    uuu * p0.dy + 3 * uu * t * p1.dy + 3 * u * tt * p2.dy + ttt * p3.dy,
  );
}

Offset cubicBezierDeriv(Offset p0, Offset p1, Offset p2, Offset p3, double t) {
  final u = 1.0 - t;
  final a = 3 * u * u;
  final b = 6 * u * t;
  final c = 3 * t * t;

  final d1 = p1 - p0;
  final d2 = p2 - p1;
  final d3 = p3 - p2;

  return Offset(a * d1.dx + b * d2.dx + c * d3.dx, a * d1.dy + b * d2.dy + c * d3.dy);
}

Offset rotate(Offset v, double a) {
  final ca = cos(a);
  final sa = sin(a);
  return Offset(v.dx * ca - v.dy * sa, v.dx * sa + v.dy * ca);
}

Offset norm(Offset v) {
  final l = sqrt(v.dx * v.dx + v.dy * v.dy);
  if (l < 1e-6) return const Offset(1, 0);
  return Offset(v.dx / l, v.dy / l);
}

Offset normalLeft(Offset tangent) => Offset(-tangent.dy, tangent.dx);

double smoothstep(double x) {
  final t = x.clamp(0.0, 1.0);
  return t * t * (3 - 2 * t);
}
