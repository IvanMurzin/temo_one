import 'dart:io';

import 'package:image/image.dart' as img;

/// Линейная интерполяция
int lerpInt(int a, int b, double t) => (a + (b - a) * t).round();

/// Перекраска в пастельно-синий с сохранением объёма (теней/бликов).
/// [strength] 0..1: 1 = полностью перекрашено, 0 = без изменений.
/// [contrast] около 1.0: >1 усиливает объём, <1 делает мягче.
img.Image recolorPastelBlue(img.Image src, {double strength = 0.92, double contrast = 1.05}) {
  img.ColorRgb8 light = img.ColorRgb8(235, 245, 255); // свет
  img.ColorRgb8 dark = img.ColorRgb8(120, 175, 230); // тень
  strength = strength.clamp(0.0, 1.0);

  final out = img.Image.from(src); // копия

  // Для контраста: y' = (y - 0.5)*contrast + 0.5
  double applyContrast(double y) {
    final v = (y - 0.5) * contrast + 0.5;
    return v.clamp(0.0, 1.0);
  }

  for (int y = 0; y < src.height; y++) {
    for (int x = 0; x < src.width; x++) {
      final p = src.getPixel(x, y);

      final a = p.a; // 0..255
      if (a == 0) {
        // полностью прозрачный — можно не трогать
        continue;
      }

      final r = p.r;
      final g = p.g;
      final b = p.b;

      // Яркость (примерно как в большинстве редакторов)
      double lum = (0.2126 * r + 0.7152 * g + 0.0722 * b) / 255.0;
      lum = applyContrast(lum);

      // Маппинг яркости в градиент dark -> light
      final cr = lerpInt(dark.r.toInt(), light.r.toInt(), lum);
      final cg = lerpInt(dark.g.toInt(), light.g.toInt(), lum);
      final cb = lerpInt(dark.b.toInt(), light.b.toInt(), lum);

      // Смешиваем с исходником, чтобы сохранить мягкие детали
      final nr = lerpInt(r.toInt(), cr, strength);
      final ng = lerpInt(g.toInt(), cg, strength);
      final nb = lerpInt(b.toInt(), cb, strength);

      out.setPixelRgba(x, y, nr, ng, nb, a);
    }
  }

  return out;
}

Future<void> main() async {
  final inputPath = 'body_0.png';
  final outputPath = 'body_pastel_blue.png';

  final bytes = await File(inputPath).readAsBytes();
  final decoded = img.decodePng(bytes);
  if (decoded == null) {
    throw Exception('Не удалось декодировать PNG: $inputPath');
  }

  final recolored = recolorPastelBlue(decoded);
  final outBytes = img.encodePng(recolored);

  await File(outputPath).writeAsBytes(outBytes);
  print('Saved: $outputPath');
}
