import "dart:math";

import "package:flame/components.dart";
import "package:flame/effects.dart";
import "package:flame/palette.dart";
import "package:flutter/material.dart";
import "package:temo_one/presentation/minigame/flame/constants/minigame_constants.dart";

/// Bad puff effect: gray circles with light spread + X cross that fade out.
class BadPuffFx extends PositionComponent {
  BadPuffFx({required Vector2 position})
      : _random = Random(),
        super(position: position, anchor: Anchor.center);

  final Random _random;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    _addParticles();
    _addCross();
  }

  void _addParticles() {
    final count = MinigameConstants.fxPuffParticleMinCount +
        _random.nextInt(MinigameConstants.fxPuffParticleMaxCount - MinigameConstants.fxPuffParticleMinCount + 1);
    for (int i = 0; i < count; i++) {
      add(_PuffParticle(random: _random));
    }
  }

  void _addCross() {
    final lineLength = MinigameConstants.fxCrossSize * 1.414; // sqrt(2) for diagonal
    final lineSize = Vector2(lineLength, MinigameConstants.fxCrossLineWidth);
    final crossColor = Colors.red.shade300;

    final line1 = RectangleComponent(
      size: lineSize,
      position: Vector2.zero(),
      anchor: Anchor.center,
      angle: pi / 4,
      paint: Paint()..color = crossColor,
    );
    final line2 = RectangleComponent(
      size: lineSize,
      position: Vector2.zero(),
      anchor: Anchor.center,
      angle: -pi / 4,
      paint: Paint()..color = crossColor,
    );

    add(line1);
    add(line2);

    _addFadeToLine(line1);
    _addFadeToLine(line2);
  }

  void _addFadeToLine(RectangleComponent line) {
    line.add(
      OpacityEffect.to(
        0.0,
        EffectController(duration: MinigameConstants.fxPuffDuration),
      ),
    );
  }
}

class _PuffParticle extends CircleComponent {
  _PuffParticle({required Random random})
      : super(
          radius: MinigameConstants.fxPuffParticleMinRadius +
              random.nextDouble() *
                  (MinigameConstants.fxPuffParticleMaxRadius - MinigameConstants.fxPuffParticleMinRadius),
          position: Vector2.zero(),
          paint: BasicPalette.gray.paint(),
          anchor: Anchor.center,
        ) {
    final velocity = _calculateVelocity(random);
    _addMovement(velocity);
    _addFade();
  }

  Vector2 _calculateVelocity(Random random) {
    final angle = random.nextDouble() * 2 * pi;
    final speed = MinigameConstants.fxPuffParticleMinSpeed +
        random.nextDouble() *
            (MinigameConstants.fxPuffParticleMaxSpeed - MinigameConstants.fxPuffParticleMinSpeed);
    return Vector2(cos(angle) * speed, sin(angle) * speed);
  }

  void _addMovement(Vector2 velocity) {
    add(
      MoveByEffect(
        velocity * MinigameConstants.fxPuffDuration,
        EffectController(duration: MinigameConstants.fxPuffDuration),
      ),
    );
  }

  void _addFade() {
    add(
      OpacityEffect.to(
        0.0,
        EffectController(duration: MinigameConstants.fxPuffDuration),
        onComplete: removeFromParent,
      ),
    );
  }
}


