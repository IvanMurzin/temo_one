int argb(int a, int r, int g, int b) {
  return ((a & 0xFF) << 24) | ((r & 0xFF) << 16) | ((g & 0xFF) << 8) | (b & 0xFF);
}

int withAlpha(int color, int a) {
  final r = (color >> 16) & 0xFF;
  final g = (color >> 8) & 0xFF;
  final b = color & 0xFF;
  return argb(a, r, g, b);
}

int lerpColor(int c1, int c2, double t) {
  final a1 = (c1 >> 24) & 0xFF;
  final r1 = (c1 >> 16) & 0xFF;
  final g1 = (c1 >> 8) & 0xFF;
  final b1 = c1 & 0xFF;

  final a2 = (c2 >> 24) & 0xFF;
  final r2 = (c2 >> 16) & 0xFF;
  final g2 = (c2 >> 8) & 0xFF;
  final b2 = c2 & 0xFF;

  int l(int x, int y) => (x + (y - x) * t).round().clamp(0, 255);

  return argb(l(a1, a2), l(r1, r2), l(g1, g2), l(b1, b2));
}

/// h: 0..360, s: 0..1, l: 0..1
int hslToArgb(double h, double s, double l, {int a = 0xFF}) {
  final c = (1 - (2 * l - 1).abs()) * s;
  final hh = (h % 360) / 60.0;
  final x = c * (1 - ((hh % 2) - 1).abs());

  double r1 = 0, g1 = 0, b1 = 0;
  if (hh >= 0 && hh < 1) {
    r1 = c;
    g1 = x;
    b1 = 0;
  } else if (hh >= 1 && hh < 2) {
    r1 = x;
    g1 = c;
    b1 = 0;
  } else if (hh >= 2 && hh < 3) {
    r1 = 0;
    g1 = c;
    b1 = x;
  } else if (hh >= 3 && hh < 4) {
    r1 = 0;
    g1 = x;
    b1 = c;
  } else if (hh >= 4 && hh < 5) {
    r1 = x;
    g1 = 0;
    b1 = c;
  } else {
    r1 = c;
    g1 = 0;
    b1 = x;
  }

  final m = l - c / 2;
  int to255(double v) => ((v + m) * 255).round().clamp(0, 255);

  return argb(a, to255(r1), to255(g1), to255(b1));
}
