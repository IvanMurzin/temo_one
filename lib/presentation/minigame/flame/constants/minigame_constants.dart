import "package:flame/components.dart";

/// Constants for the tap-collect minigame.
/// Centralized configuration to avoid magic numbers and improve maintainability.
abstract final class MinigameConstants {
  MinigameConstants._();

  // Game timing
  static const Duration gameDuration = Duration(seconds: 45);
  static const Duration itemLifetime = Duration(milliseconds: 1600);
  static const Duration hudUpdateInterval = Duration(milliseconds: 250);

  // Spawn system
  static const int maxItemsOnScreen = 5;
  static const int maxSpawnAttempts = 5;
  static const double minSpawnDistance = 96.0;

  // Spawn intervals by segment (9s segments, ramping difficulty)
  static const List<double> spawnIntervals = [0.90, 0.80, 0.72, 0.65, 0.58];
  static const int spawnSegmentDuration = 9; // seconds

  // Double spawn chance (ramps from base to max)
  static const double doubleSpawnChanceBase = 0.20;
  static const double doubleSpawnChanceMax = 0.55;

  // Item properties
  static const double badItemChance = 0.20;
  static const double itemBaseSizeValue = 88.0;
  static Vector2 get itemBaseSize => Vector2.all(itemBaseSizeValue);
  static const double itemSizeVariationBad = 0.1; // 0.95-1.05x
  static const double itemSizeVariationGood = 0.15; // 0.9-1.05x

  // Visual layout
  static const double hudReservedTopPx = 140.0;

  // Scoring
  static const int scorePerGoodItem = 1;
  static const int scorePenaltyBadItem = 2;
  static const int streakMultiplierThreshold = 8;
  static const int maxMultiplier = 4;

  // Animation durations
  static const double animationSpawnOvershoot = 0.1;
  static const double animationSpawnSettle = 0.05;
  static const double animationBadBounceDown = 0.05;
  static const double animationBadBounceUp = 0.05;
  static const double animationBadFade = 0.12;
  static const double animationGoodScaleUp = 0.08;
  static const double animationGoodShrink = 0.12;
  static const double animationGoodFade = 0.12;
  static const double animationItemLifetimeFade = 0.12;

  // Item movement
  static const double itemRotationAmplitude = 0.15; // radians
  static const double itemRotationDuration = 0.6;
  static const double itemSwayAmount = 20.0;
  static const double itemSwayDuration = 0.8;

  // FX durations
  static const double fxFlashDuration = 0.18;
  static const double fxPuffDuration = 0.30;
  static const double fxFloatingTextDuration = 0.35;
  static const double fxFloatingTextMoveDistance = 18.0;
  static const double fxTapRingDuration = 0.26;
  static const double fxPopParticlesDuration = 0.55;
  static const double fxPopParticlesPopDuration = 0.08;

  // FX visual properties
  static const double fxFlashOpacity = 0.15;
  static const double fxCrossSize = 16.0;
  static const double fxCrossLineWidth = 2.5;
  static const double fxPuffParticleMinRadius = 4.0;
  static const double fxPuffParticleMaxRadius = 7.0;
  static const double fxPuffParticleMinSpeed = 20.0;
  static const double fxPuffParticleMaxSpeed = 40.0;
  static const int fxPuffParticleMinCount = 2;
  static const int fxPuffParticleMaxCount = 3;
  static const double fxPopParticleMinRadius = 2.0;
  static const double fxPopParticleMaxRadius = 6.0;
  static const double fxPopParticleMinSpeed = 30.0;
  static const double fxPopParticleMaxSpeed = 60.0;
  static const int fxPopParticleMinCount = 8;
  static const int fxPopParticleMaxCount = 14;
  static const double fxPopParticleDamping = 0.92;
  static const double fxPopParticleMinAlpha = 0.7;
  static const double fxPopParticleMaxAlpha = 1.0;
  static const double fxTapRingStartRadius = 8.0;
  static const double fxTapRingEndRadius = 28.0;
  static const double fxTapRingStrokeWidth = 2.0;
  static const double fxFloatingTextFontSize = 24.0;
  static const double fxFloatingTextShadowAlpha = 0.5;
  static const double fxFloatingTextShadowBlur = 2.0;

  // Mock reward (UI-only, for result screen)
  static const int mockRewardBase = 10;
  static const int mockRewardPerScore = 1;
  static const int mockRewardMax = 200;
}
