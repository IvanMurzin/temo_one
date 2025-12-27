import "dart:math";

import "package:flame/components.dart";
import "package:flame/effects.dart";
import "package:flame/palette.dart";
import "package:temo_one/presentation/minigame/flame/constants/minigame_constants.dart";

/// Pop particles effect: small circles with velocity that fade out.
/// Extended lifetime and improved motion for better visual feedback.
class PopParticlesFx extends PositionComponent {
  PopParticlesFx({required Vector2 position}) : _random = Random(), super(position: position);

  final Random _random;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    _spawnParticles();
  }

  void _spawnParticles() {
    final count = MinigameConstants.fxPopParticleMinCount +
        _random.nextInt(
          MinigameConstants.fxPopParticleMaxCount - MinigameConstants.fxPopParticleMinCount + 1,
        );
    for (int i = 0; i < count; i++) {
      add(_Particle(random: _random));
    }
  }
}

class _Particle extends CircleComponent {
  _Particle({required Random random})
      : _velocity = _calculateInitialVelocity(random),
        super(
          radius: MinigameConstants.fxPopParticleMinRadius +
              random.nextDouble() *
                  (MinigameConstants.fxPopParticleMaxRadius - MinigameConstants.fxPopParticleMinRadius),
          position: Vector2.zero(),
          paint: BasicPalette.yellow.paint()
            ..color = BasicPalette.yellow.color.withValues(
              alpha: MinigameConstants.fxPopParticleMinAlpha +
                  random.nextDouble() *
                      (MinigameConstants.fxPopParticleMaxAlpha - MinigameConstants.fxPopParticleMinAlpha),
            ),
          anchor: Anchor.center,
        ) {
    _addPopAnimation();
    _addFadeEffect();
  }

  Vector2 _velocity;
  double _age = 0.0;

  static Vector2 _calculateInitialVelocity(Random random) {
    final angle = random.nextDouble() * 2 * pi;
    final speed = MinigameConstants.fxPopParticleMinSpeed +
        random.nextDouble() *
            (MinigameConstants.fxPopParticleMaxSpeed - MinigameConstants.fxPopParticleMinSpeed);
    return Vector2(cos(angle) * speed, sin(angle) * speed);
  }

  void _addPopAnimation() {
    scale = Vector2.all(0.8);
    add(
      ScaleEffect.to(
        Vector2.all(1.0),
        EffectController(duration: MinigameConstants.fxPopParticlesPopDuration),
      ),
    );
  }

  void _addFadeEffect() {
    add(
      OpacityEffect.to(
        0.0,
        EffectController(duration: MinigameConstants.fxPopParticlesDuration),
        onComplete: removeFromParent,
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    _age += dt;

    if (_age < MinigameConstants.fxPopParticlesDuration) {
      _applyDamping(dt);
      position += _velocity * dt;
    }
  }

  void _applyDamping(double dt) {
    final dampingFactor = pow(MinigameConstants.fxPopParticleDamping, dt).toDouble();
    _velocity *= dampingFactor;
  }
}


