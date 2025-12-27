import "package:flame/components.dart";
import "package:temo_one/presentation/minigame/flame/components/fx/bad_flash_fx.dart";
import "package:temo_one/presentation/minigame/flame/components/fx/bad_puff_fx.dart";
import "package:temo_one/presentation/minigame/flame/components/fx/floating_text_fx.dart";
import "package:temo_one/presentation/minigame/flame/tap_collect_game.dart";

/// FX layer container for visual effects (rings, particles, etc.).
/// Added above items but below HUD.
class FxLayer extends Component with HasGameReference<TapCollectGame> {
  FxLayer() : super(priority: 1);

  static const int _flashPriority = -10;

  void spawnBadFlash() {
    final flash = BadFlashFx();
    flash.priority = _flashPriority;
    add(flash);
  }

  void spawnBadPuff(Vector2 position) {
    add(BadPuffFx(position: position));
  }

  void spawnFloatingText(String text, Vector2 position) {
    add(FloatingTextFx(text: text, position: position));
  }
}


