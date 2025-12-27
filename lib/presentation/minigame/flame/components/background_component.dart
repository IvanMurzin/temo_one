import "dart:ui";

import "package:flame/components.dart";
import "package:temo_one/presentation/minigame/flame/tap_collect_game.dart";

/// Background sprite component that fills the entire game area.
/// Updates size automatically when game resizes.
class BackgroundComponent extends SpriteComponent with HasGameReference<TapCollectGame> {
  BackgroundComponent({required Image image})
      : super(
          sprite: Sprite(image),
          priority: -1,
        );

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    if (_isSizeValid(size)) {
      this.size = size;
      position = Vector2.zero();
      anchor = Anchor.topLeft;
    }
  }

  bool _isSizeValid(Vector2 size) =>
      size.x > 0 && size.y > 0 && size.x.isFinite && size.y.isFinite;
}

