import "dart:math";
import "dart:ui";

import "package:flame/components.dart";
import "package:flame/effects.dart";
import "package:flame/events.dart";
import "package:temo_one/presentation/minigame/flame/constants/minigame_constants.dart";
import "package:temo_one/presentation/minigame/flame/tap_collect_game.dart";

/// Flying item component (treat or bad) that drifts across the screen.
class FlyingItemComponent extends SpriteComponent
    with HasGameReference<TapCollectGame>, TapCallbacks {
  FlyingItemComponent({
    required Image image,
    required this.isBad,
    required this.lifetime,
    required Vector2 spawnPosition,
    required this.targetPosition,
  }) : _random = Random(),
       super(sprite: Sprite(image), anchor: Anchor.center, priority: 0) {
    position = spawnPosition;
  }

  final bool isBad;
  final Duration lifetime;
  final Vector2 targetPosition;
  final Random _random;

  bool _consumed = false;
  DateTime? _spawnTime;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    _initializeSize();
    _spawnTime = DateTime.now();
    _addMovementEffects();
    _addSpawnAnimation();
  }

  void _initializeSize() {
    final sizeVariation = isBad
        ? (0.95 + _random.nextDouble() * MinigameConstants.itemSizeVariationBad)
        : (0.9 + _random.nextDouble() * MinigameConstants.itemSizeVariationGood);
    size = game.itemSize * sizeVariation;
    anchor = Anchor.center;
  }

  void _addMovementEffects() {
    final lifetimeSeconds = lifetime.inMilliseconds / 1000.0;
    add(MoveEffect.to(targetPosition, EffectController(duration: lifetimeSeconds)));

    final rotationAngle =
        (_random.nextDouble() * 2 - 1) * MinigameConstants.itemRotationAmplitude * pi;
    add(
      RotateEffect.by(
        rotationAngle,
        EffectController(
          duration: MinigameConstants.itemRotationDuration,
          alternate: true,
          infinite: true,
        ),
      ),
    );

    final swayDirection = _random.nextBool()
        ? Vector2(0, MinigameConstants.itemSwayAmount)
        : Vector2(MinigameConstants.itemSwayAmount, 0);
    add(
      MoveByEffect(
        swayDirection,
        EffectController(
          duration: MinigameConstants.itemSwayDuration,
          alternate: true,
          infinite: true,
        ),
      ),
    );
  }

  void _addSpawnAnimation() {
    scale = Vector2.all(0.85);
    add(
      SequenceEffect([
        ScaleEffect.to(
          Vector2.all(1.06),
          EffectController(duration: MinigameConstants.animationSpawnOvershoot),
        ),
        ScaleEffect.to(
          Vector2.all(1.0),
          EffectController(duration: MinigameConstants.animationSpawnSettle),
        ),
      ]),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!_consumed && _spawnTime != null) {
      _checkLifetime();
    }
  }

  void _checkLifetime() {
    final age = DateTime.now().difference(_spawnTime!);
    if (age >= lifetime && !_consumed) {
      _consumed = true;
      add(
        OpacityEffect.to(
          0.0,
          EffectController(duration: MinigameConstants.animationItemLifetimeFade),
          onComplete: removeFromParent,
        ),
      );
    }
  }

  @override
  bool onTapDown(TapDownEvent event) {
    if (_consumed || game.isFinished) return false;

    _consumed = true;
    _stopAllEffects();
    game.handleItemTap(this, position);
    return true;
  }

  void _stopAllEffects() {
    removeAll(children.whereType<Effect>());
  }

  void consume({required bool isBad}) {
    _stopAllEffects();
    if (isBad) {
      _playBadAnimation();
    } else {
      _playGoodAnimation();
    }
  }

  void _playBadAnimation() {
    add(
      SequenceEffect([
        ScaleEffect.to(
          Vector2.all(0.92),
          EffectController(duration: MinigameConstants.animationBadBounceDown),
        ),
        ScaleEffect.to(
          Vector2.all(1.0),
          EffectController(duration: MinigameConstants.animationBadBounceUp),
        ),
        OpacityEffect.to(
          0.0,
          EffectController(duration: MinigameConstants.animationBadFade),
          onComplete: removeFromParent,
        ),
      ]),
    );
  }

  void _playGoodAnimation() {
    add(
      ScaleEffect.to(
        Vector2.all(1.15),
        EffectController(duration: MinigameConstants.animationGoodScaleUp),
      ),
    );

    add(
      TimerComponent(
        period: MinigameConstants.animationGoodScaleUp,
        onTick: () {
          add(
            ScaleEffect.to(
              Vector2.all(0.0),
              EffectController(duration: MinigameConstants.animationGoodShrink),
            ),
          );
          add(
            OpacityEffect.to(
              0.0,
              EffectController(duration: MinigameConstants.animationGoodFade),
              onComplete: removeFromParent,
            ),
          );
        },
        removeOnFinish: true,
      ),
    );
  }
}
