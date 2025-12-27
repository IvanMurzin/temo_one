import "package:flame/components.dart";
import "package:flame/effects.dart";
import "package:flame/palette.dart";
import "package:flutter/material.dart";
import "package:temo_one/presentation/minigame/flame/constants/minigame_constants.dart";

/// Tap ring effect: circle stroke that expands and fades.
/// Extended duration with smooth easing for better visibility.
class TapRingFx extends CircleComponent {
  TapRingFx({required Vector2 position})
      : super(
          radius: MinigameConstants.fxTapRingStartRadius,
          position: position,
          paint: BasicPalette.white.paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = MinigameConstants.fxTapRingStrokeWidth,
          anchor: Anchor.center,
        );

  @override
  Future<void> onLoad() async {
    super.onLoad();
    _addScaleEffect();
    _addFadeEffect();
  }

  void _addScaleEffect() {
    final scaleFactor = MinigameConstants.fxTapRingEndRadius / MinigameConstants.fxTapRingStartRadius;
    add(
      ScaleEffect.to(
        Vector2.all(scaleFactor),
        EffectController(
          duration: MinigameConstants.fxTapRingDuration,
          curve: Curves.easeOutCubic,
        ),
      ),
    );
  }

  void _addFadeEffect() {
    add(
      OpacityEffect.to(
        0.0,
        EffectController(
          duration: MinigameConstants.fxTapRingDuration,
          curve: Curves.easeOutCubic,
        ),
        onComplete: removeFromParent,
      ),
    );
  }
}

