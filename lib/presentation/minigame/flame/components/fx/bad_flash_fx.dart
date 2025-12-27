import "package:flame/components.dart";
import "package:flame/effects.dart";
import "package:flutter/material.dart";
import "package:temo_one/presentation/minigame/flame/constants/minigame_constants.dart";
import "package:temo_one/presentation/minigame/flame/tap_collect_game.dart";

/// Bad flash effect: red tint overlay that fades out quickly.
/// Covers entire screen to provide strong visual feedback for bad taps.
class BadFlashFx extends RectangleComponent with HasGameReference<TapCollectGame> {
  BadFlashFx() : super(paint: Paint());

  @override
  Future<void> onLoad() async {
    super.onLoad();
    _initializeSize();
    _initializeColor();
    _addFadeEffect();
  }

  void _initializeSize() {
    size = game.size;
    position = Vector2.zero();
    anchor = Anchor.topLeft;
  }

  void _initializeColor() {
    paint.color = Colors.red.withValues(alpha: MinigameConstants.fxFlashOpacity);
  }

  void _addFadeEffect() {
    add(
      OpacityEffect.to(
        0.0,
        EffectController(duration: MinigameConstants.fxFlashDuration),
        onComplete: removeFromParent,
      ),
    );
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    if (_isSizeValid(size)) {
      this.size = size;
      position = Vector2.zero();
    }
  }

  bool _isSizeValid(Vector2 size) =>
      size.x > 0 && size.y > 0 && size.x.isFinite && size.y.isFinite;
}

