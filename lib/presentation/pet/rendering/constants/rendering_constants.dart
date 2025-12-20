import 'dart:ui';

/// Constants used across rendering layers to avoid magic numbers
class RenderingConstants {
  RenderingConstants._();

  // === Body & Head Dimensions ===
  static const double bodyWidthBase = 0.60;
  static const double bodyHeightBase = 0.78;
  static const double headWidthBase = 0.52;
  static const double headHeightBase = 0.46;
  static const Offset bodyCenterOffset = Offset(0.0, 0.12);
  static const double headCenterOffsetY = 0.62;
  static const double groundYOffset = 0.05;

  // === Paw Positioning ===
  static const double frontPawHorizontalK = 0.30;
  static const double backPawHorizontalK = 0.22;
  static const double frontPawVerticalOffset = -0.004;
  static const double backPawVerticalOffset = -0.010;
  static const double oldPawHorizontalOffset = 0.22;
  static const double oldPawVerticalOffset = -0.02;

  // === Ear Positioning ===
  static const double earBaseHorizontalOffset = 0.32;
  static const double earBaseVerticalOffset = 0.18;
  static const double earAngleClamp = 0.42;
  static const double earSizeMultiplier = 0.95;
  static const double earSizeMin = 0.7;
  static const double earSizeMax = 1.4;

  // === Face Positioning ===
  static const double faceCenterVerticalOffset = 0.05;

  // === Tail Dimensions ===
  static const double tailBaseWidthFluffy = 0.055;
  static const double tailBaseWidthLong = 0.040;
  static const double tailBaseWidthCurl = 0.044;
  static const double tailBaseWidthShort = 0.046;
  static const double tailTipWidthBase = 0.12;
  static const double tailTipWidthMultiplier = 0.06;
  static const double tailTaperExponent = 1.7;

  // === Limb Dimensions ===
  static const double backPawWidthBase = 0.082;
  static const double backPawHeightBase = 0.125;
  static const double frontPawWidthBase = 0.102;
  static const double frontPawHeightBase = 0.150;
  static const double backPawLiftMultiplier = 0.006;
  static const double frontPawLiftMultiplier = 0.010;

  // === State Thresholds ===
  // @deprecated Use GameConfig.thresholds instead (passed via PetRenderInput.config).
  // These constants are kept for backward compatibility but should not be used for new code.
  @Deprecated("Use GameConfig.thresholds.dirtinessRenderStart instead")
  static const int dirtinessThreshold = 35; // config.thresholds.dirtinessRenderStart
  @Deprecated("Use GameConfig.thresholds.hungerRenderStart instead")
  static const int hungerStartThreshold = 55; // config.thresholds.hungerRenderStart
  @Deprecated("Use GameConfig.thresholds.sleepinessRenderStart instead")
  static const int sleepinessStartThreshold = 60; // config.thresholds.sleepinessRenderStart

  // === Seed Offsets (for deterministic randomness) ===
  static const int seedOffsetDirt = 0xD17D17;
  static const int seedOffsetPatternBody = 0xA11CE;
  static const int seedOffsetPatternHead = 0xBEEF;
  static const int seedOffsetBlink = 0xBADC0DE;

  // === Dirt Overlay ===
  static const double dirtinessRange = 65.0;
  static const double dirtMinSpots = 3.0;
  static const double dirtMaxSpots = 18.0;
  static const double dirtSpotsMultiplier = 14.0;
  static const double dirtBaseOpacity = 0.06;
  static const double dirtMaxOpacity = 0.16;
  static const double dirtOpacityMultiplier = 0.10;
  static const double dirtYDistributionPower = 0.55;
  static const double dirtYMin = 0.30;
  static const double dirtYMax = 0.70;
  static const double dirtSpotSizeMin = 0.018;
  static const double dirtSpotSizeMax = 0.040;
  static const double dirtSpotSizeKMin = 0.65;
  static const double dirtSpotSizeKMax = 0.75;
  static const int dirtBlobCirclesMin = 4;
  static const int dirtBlobCirclesMax = 7;
  static const double dirtBlobRadiusMin = 0.55;
  static const double dirtBlobRadiusMax = 1.10;
  static const double dirtBlobOffsetX = 0.55;
  static const double dirtBlobOffsetY = 0.45;
  static const double dirtSpecklesMin = 12.0;
  static const double dirtSpecklesMax = 40.0;
  static const double dirtSpecklesMultiplier = 28.0;
  static const double dirtSpeckleOpacityMin = 0.04;
  static const double dirtSpeckleOpacityMax = 0.10;
  static const double dirtSpeckleOpacityMultiplier = 0.06;
  static const double dirtSpeckleYMin = 0.35;
  static const double dirtSpeckleYMax = 1.0;
  static const double dirtSpeckleSizeMin = 0.004;
  static const double dirtSpeckleSizeMax = 0.007;
  static const double dirtSpeckleSizeKMin = 0.7;
  static const double dirtSpeckleSizeKMax = 1.3;
  static const double dirtFaceClearWidth = 0.62;
  static const double dirtFaceClearHeight = 0.55;
  static const double dirtFaceClearVerticalOffset = 0.06;
  static const double dirtBoundsInflate = 0.02;

  // === Animation ===
  static const double breathMin = 0.98;
  static const double breathMax = 1.06;
  static const double bobMin = 6.0;
  static const double bobMax = -6.0;

  // === Chubbiness & Scale Clamps ===
  static const double chubbinessMin = 0.75;
  static const double chubbinessMax = 1.35;
  static const double headScaleMin = 0.95;
  static const double headScaleMax = 1.35;

  // === Paw Path ===
  static const double pawTopWidthMultiplier = 0.70;
  static const double pawBottomWidthMultiplier = 1.00;
  static const double pawAnkleVerticalPosition = 0.62;
  static const double pawSideMidVerticalPosition = 0.36;
  static const double pawTopStartOffset = 0.10;
  static const double pawBottomBumpOffset = 0.10;
  static const double pawToeBumpOffset = 0.24;
  static const double pawToeBumpHeight = 0.10;
  static const double pawTopArcOffset = 0.02;
  static const double pawDropShadowOffset = 0.010;
  static const double pawRootShadowWidthMultiplier = 1.35;
  static const double pawRootShadowHeightMultiplier = 0.30;
  static const double pawRootShadowVerticalOffset = 0.006;
  static const double pawPadMainVerticalPosition = 0.22;
  static const double pawPadMainWidthMultiplier = 0.45;
  static const double pawPadMainHeightMultiplier = 0.22;
  static const double pawToeVerticalPosition = 0.10;
  static const double pawToeHorizontalOffset = 0.22;
  static const double pawToeRadius1 = 0.11;
  static const double pawToeRadius2 = 0.10;

  // === Body Shape Parameters ===
  static const double eggFlatBottom = 0.10;
  static const double eggNeckPinch = 0.10;
  static const double eggBottomWide = 0.14;
  static const double eggDefaultFlatBottom = 0.11;
  static const double eggDefaultNeckPinch = 0.12;
  static const double eggDefaultBottomWide = 0.16;
  static const double beanNeckPinch = 0.14;
  static const double beanBottomWide = 0.16;
  static const double bearFlatBottom = 0.10;
  static const double bearNeckPinch = 0.06;
  static const double bearBottomWide = 0.20;
  static const double catFlatBottom = 0.10;
  static const double catNeckPinch = 0.10;
  static const double catBottomWide = 0.10;
  static const double blobFlatBottom = 0.12;
  static const double blobNeckPinch = 0.12;
  static const double blobBottomWide = 0.14;
}
