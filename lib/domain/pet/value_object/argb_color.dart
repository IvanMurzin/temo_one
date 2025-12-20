import 'package:freezed_annotation/freezed_annotation.dart';

part 'argb_color.freezed.dart';

@freezed
abstract class ArgbColor with _$ArgbColor {
  const ArgbColor._();

  /// value: 0xAARRGGBB
  const factory ArgbColor(int value) = _ArgbColor;

  bool get isValid => value >= 0x00000000 && value <= 0xFFFFFFFF;

  int get a => (value >> 24) & 0xFF;
  int get r => (value >> 16) & 0xFF;
  int get g => (value >> 8) & 0xFF;
  int get b => value & 0xFF;

  static ArgbColor fromRgb(int r, int g, int b, {int a = 0xFF}) {
    final v = ((a & 0xFF) << 24) | ((r & 0xFF) << 16) | ((g & 0xFF) << 8) | (b & 0xFF);
    return ArgbColor(v);
  }
}
