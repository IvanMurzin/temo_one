import "dart:math";
import "dart:ui";

import "package:flame/components.dart";
import "package:flame/game.dart";
import "package:temo_one/domain/minigame/entity/mini_game_outcome.dart";
import "package:temo_one/presentation/minigame/flame/components/background_component.dart";
import "package:temo_one/presentation/minigame/flame/components/flying_item.dart";
import "package:temo_one/presentation/minigame/flame/components/fx/fx_layer.dart";
import "package:temo_one/presentation/minigame/flame/components/fx/pop_particles_fx.dart";
import "package:temo_one/presentation/minigame/flame/components/fx/tap_ring_fx.dart";
import "package:temo_one/presentation/minigame/flame/constants/minigame_constants.dart";

/// Tap-to-collect minigame with moving items.
/// Players tap good items to collect points and avoid bad items.
class TapCollectGame extends FlameGame with HasGameReference {
  TapCollectGame({required this.onFinished}) : super();

  final void Function(MiniGameOutcome outcome) onFinished;

  // Game state
  int score = 0;
  int collected = 0;
  int streak = 0;
  Duration elapsed = Duration.zero;
  bool _finished = false;

  // Spawn system
  double _spawnAccumulator = 0.0;
  final Random _random = Random();

  // Components
  FxLayer? _fxLayer;

  // Getters
  Duration get timeLeft {
    final remaining = MinigameConstants.gameDuration - elapsed;
    return remaining.isNegative ? Duration.zero : remaining;
  }

  Vector2 get itemSize => MinigameConstants.itemBaseSize;

  bool get isFinished => _finished;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    await _loadAssets();
    await _initializeComponents();
  }

  Future<void> _loadAssets() async {
    // Flame automatically prepends "assets/images/" to paths
    await images.loadAll([
      "minigame/catch_treates/mg_background.png",
      "minigame/catch_treates/mg_treat_01.png",
      "minigame/catch_treates/mg_treat_02.png",
      "minigame/catch_treates/mg_treat_03.png",
      "minigame/catch_treates/mg_bad_01.png",
      "minigame/catch_treates/mg_bad_02.png",
    ]);
  }

  Future<void> _initializeComponents() async {
    final bgImage = await images.load("minigame/catch_treates/mg_background.png");
    add(BackgroundComponent(image: bgImage));

    _fxLayer = FxLayer();
    add(_fxLayer!);
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (_finished || !_isSizeValid()) return;

    _updateElapsedTime(dt);

    if (_isTimeLimitReached()) {
      finish(completed: true);
      return;
    }

    _updateSpawnSystem(dt);
  }

  bool _isSizeValid() => size.x > 0 && size.y > 0;

  void _updateElapsedTime(double dt) {
    elapsed += Duration(milliseconds: (dt * 1000).round());
  }

  bool _isTimeLimitReached() => elapsed >= MinigameConstants.gameDuration;

  void _updateSpawnSystem(double dt) {
    final spawnInterval = _calculateSpawnInterval();
    _spawnAccumulator += dt;

    final activeItems = children.whereType<FlyingItemComponent>().length;
    if (activeItems >= MinigameConstants.maxItemsOnScreen) return;
    if (_spawnAccumulator < spawnInterval) return;

    _spawnAccumulator = 0.0;
    _spawnItems(activeItems);
  }

  void _spawnItems(int activeItems) {
    final doubleSpawnChance = _calculateDoubleSpawnChance();
    final shouldSpawnTwo = _random.nextDouble() < doubleSpawnChance;

    _spawnItem();
    if (shouldSpawnTwo && activeItems < MinigameConstants.maxItemsOnScreen - 1) {
      _spawnItem();
    }
  }

  double _calculateSpawnInterval() {
    final segment = (elapsed.inSeconds / MinigameConstants.spawnSegmentDuration).floor();
    final index = segment.clamp(0, MinigameConstants.spawnIntervals.length - 1);
    return MinigameConstants.spawnIntervals[index];
  }

  double _calculateDoubleSpawnChance() {
    final progress = elapsed.inSeconds / MinigameConstants.gameDuration.inSeconds;
    return MinigameConstants.doubleSpawnChanceBase +
        (progress *
            (MinigameConstants.doubleSpawnChanceMax - MinigameConstants.doubleSpawnChanceBase));
  }

  void _spawnItem() {
    if (!_isSizeValid()) return;

    final isBad = _random.nextDouble() < MinigameConstants.badItemChance;
    final itemImage = _getItemImage(isBad);
    final positions = _findValidSpawnPosition();

    if (positions == null) return;

    final (spawnPos, targetPos) = positions;
    add(
      FlyingItemComponent(
        image: itemImage,
        isBad: isBad,
        lifetime: MinigameConstants.itemLifetime,
        spawnPosition: spawnPos,
        targetPosition: targetPos,
      ),
    );
  }

  Image _getItemImage(bool isBad) {
    if (isBad) {
      final index = _random.nextInt(2) + 1;
      return images.fromCache("minigame/catch_treates/mg_bad_0$index.png");
    } else {
      final index = _random.nextInt(3) + 1;
      return images.fromCache("minigame/catch_treates/mg_treat_0$index.png");
    }
  }

  (Vector2, Vector2)? _findValidSpawnPosition() {
    for (int attempt = 0; attempt < MinigameConstants.maxSpawnAttempts; attempt++) {
      final candidate = _generateSpawnAndTargetPositions();
      if (candidate == null) continue;

      final (spawnPos, _) = candidate;
      if (_isPositionValid(spawnPos)) {
        return candidate;
      }
    }
    return null;
  }

  bool _isPositionValid(Vector2 spawnPos) {
    final activeItems = children.whereType<FlyingItemComponent>();
    return activeItems.every(
      (item) => (item.position - spawnPos).length >= MinigameConstants.minSpawnDistance,
    );
  }

  (Vector2, Vector2)? _generateSpawnAndTargetPositions() {
    if (!_isSizeValid()) return null;

    final edge = _SpawnEdge.values[_random.nextInt(_SpawnEdge.values.length)];
    return edge.generatePositions(_random, size, MinigameConstants.hudReservedTopPx);
  }

  void handleItemTap(FlyingItemComponent item, Vector2 tapPosition) {
    if (_finished || item.isRemoving || item.parent == null) return;

    _fxLayer?.add(TapRingFx(position: tapPosition));

    if (item.isBad) {
      _handleBadItemTap(item, tapPosition);
    } else {
      _handleGoodItemTap(item, tapPosition);
    }
  }

  void _handleBadItemTap(FlyingItemComponent item, Vector2 tapPosition) {
    score = (score - MinigameConstants.scorePenaltyBadItem).clamp(0, double.infinity).toInt();
    streak = 0;

    _fxLayer?.spawnBadFlash();
    _fxLayer?.spawnBadPuff(tapPosition);
    _fxLayer?.spawnFloatingText("-${MinigameConstants.scorePenaltyBadItem}", tapPosition);

    item.consume(isBad: true);
  }

  void _handleGoodItemTap(FlyingItemComponent item, Vector2 tapPosition) {
    collected++;
    streak++;

    final multiplier = _calculateScoreMultiplier();
    score += MinigameConstants.scorePerGoodItem * multiplier;

    _fxLayer?.add(PopParticlesFx(position: tapPosition));
    item.consume(isBad: false);
  }

  int _calculateScoreMultiplier() {
    final baseMultiplier = 1 + (streak ~/ MinigameConstants.streakMultiplierThreshold);
    return baseMultiplier.clamp(1, MinigameConstants.maxMultiplier);
  }

  void finish({required bool completed}) {
    if (_finished) return;
    _finished = true;

    pauseEngine();

    final outcomeDuration = completed
        ? (elapsed > MinigameConstants.gameDuration ? MinigameConstants.gameDuration : elapsed)
        : elapsed;

    onFinished(
      MiniGameOutcome(
        score: score,
        duration: outcomeDuration,
        completed: completed,
        collected: collected,
      ),
    );
  }

  @override
  void onRemove() {
    children.whereType<FlyingItemComponent>().forEach((item) => item.removeFromParent());
    super.onRemove();
  }
}

enum _SpawnEdge {
  left,
  right,
  bottom;

  (Vector2, Vector2) generatePositions(Random random, Vector2 gameSize, double hudTop) {
    final playableHeight = gameSize.y - hudTop;

    switch (this) {
      case _SpawnEdge.left:
        return (
          Vector2(0, hudTop + random.nextDouble() * playableHeight),
          Vector2(gameSize.x, hudTop + random.nextDouble() * playableHeight),
        );
      case _SpawnEdge.right:
        return (
          Vector2(gameSize.x, hudTop + random.nextDouble() * playableHeight),
          Vector2(0, hudTop + random.nextDouble() * playableHeight),
        );
      case _SpawnEdge.bottom:
        return (
          Vector2(random.nextDouble() * gameSize.x, gameSize.y),
          Vector2(random.nextDouble() * gameSize.x, hudTop),
        );
    }
  }
}
