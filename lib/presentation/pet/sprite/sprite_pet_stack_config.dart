import "package:flutter/widgets.dart";

/// Transform parameters for a single sprite part (position, scale, rotation).
class SpritePartXform {
  final Offset offset;
  final double scale;
  final double rotation; // radians

  const SpritePartXform({this.offset = Offset.zero, this.scale = 1.0, this.rotation = 0.0});

  SpritePartXform copyWith({Offset? offset, double? scale, double? rotation}) {
    return SpritePartXform(
      offset: offset ?? this.offset,
      scale: scale ?? this.scale,
      rotation: rotation ?? this.rotation,
    );
  }
}

/// Stack configuration for all pet sprite parts (layering order and transforms).
/// Z-order (canon v1): accBack → tail → body → ears → eyes → mouth → accFace → accHead → accNeck → accHand
class SpritePetStackConfig {
  final SpritePartXform tailBack;
  final SpritePartXform body;
  final SpritePartXform ears;
  final SpritePartXform eyes;
  final SpritePartXform mouth;
  // Accessory slot transforms
  final SpritePartXform accBack;
  final SpritePartXform accHead;
  final SpritePartXform accFace;
  final SpritePartXform accNeck;
  final SpritePartXform accHand;

  const SpritePetStackConfig({
    this.tailBack = const SpritePartXform(offset: Offset(70, 70), scale: 0.8),
    this.body = const SpritePartXform(scale: 1.0),
    this.ears = const SpritePartXform(offset: Offset(0, -60), scale: 0.75),
    this.eyes = const SpritePartXform(offset: Offset(0, -20), scale: 0.55),
    this.mouth = const SpritePartXform(offset: Offset(0, -10), scale: 0.5),
    this.accBack = const SpritePartXform(offset: Offset(0, 40), scale: 1.2),
    this.accHead = const SpritePartXform(offset: Offset(0, -100), scale: 0.3),
    this.accFace = const SpritePartXform(offset: Offset(0, -20), scale: 0.6),
    this.accNeck = const SpritePartXform(offset: Offset(0, 25), scale: 0.2),
    this.accHand = const SpritePartXform(offset: Offset(70, 30), scale: 0.3),
  });
}
