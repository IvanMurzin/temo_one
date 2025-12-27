import "package:flame/components.dart";
import "package:flame/effects.dart";
import "package:flame/text.dart";
import "package:flutter/material.dart";
import "package:temo_one/presentation/minigame/flame/constants/minigame_constants.dart";

/// Floating text effect: text that moves up and fades out.
/// Used for score feedback (e.g., "-2", "+1", etc.).
class FloatingTextFx extends PositionComponent {
  FloatingTextFx({required String text, required Vector2 position, Color? color})
    : _text = text,
      _baseColor = color ?? Colors.red.shade400,
      super(position: position, anchor: Anchor.center);

  final String _text;
  final Color _baseColor;
  double _elapsed = 0.0;
  TextComponent? _textComponent;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    _createTextComponent();
    _addMovement();
  }

  void _createTextComponent() {
    _textComponent = TextComponent(
      text: _text,
      textRenderer: TextPaint(style: _createTextStyle(1.0)),
      anchor: Anchor.center,
    );
    add(_textComponent!);
  }

  TextStyle _createTextStyle(double opacity) {
    return TextStyle(
      color: _baseColor.withValues(alpha: opacity),
      fontSize: MinigameConstants.fxFloatingTextFontSize,
      fontWeight: FontWeight.bold,
      shadows: [
        Shadow(
          color: Colors.black.withValues(
            alpha: MinigameConstants.fxFloatingTextShadowAlpha * opacity,
          ),
          blurRadius: MinigameConstants.fxFloatingTextShadowBlur,
          offset: const Offset(1, 1),
        ),
      ],
    );
  }

  void _addMovement() {
    add(
      MoveByEffect(
        Vector2(0, -MinigameConstants.fxFloatingTextMoveDistance),
        EffectController(duration: MinigameConstants.fxFloatingTextDuration),
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    _elapsed += dt;

    if (_elapsed >= MinigameConstants.fxFloatingTextDuration) {
      removeFromParent();
      return;
    }

    final opacity = 1.0 - (_elapsed / MinigameConstants.fxFloatingTextDuration);
    _updateTextOpacity(opacity);
  }

  void _updateTextOpacity(double opacity) {
    if (_textComponent != null) {
      _textComponent!.textRenderer = TextPaint(style: _createTextStyle(opacity));
    }
  }
}
