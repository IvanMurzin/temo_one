import 'package:injectable/injectable.dart';
import 'package:temo_one/core/random/seeded_rng.dart';
import 'package:temo_one/domain/pet/entity/pet_dna.dart';
import 'package:temo_one/domain/pet/service/pet_dna_generator.dart';
import 'package:temo_one/domain/pet/value_object/argb_color.dart';
import 'package:temo_one/domain/pet/value_object/pet_seed.dart';

import 'color_math.dart';

@LazySingleton(as: PetDnaGenerator)
class PetDnaGeneratorImpl implements PetDnaGenerator {
  @override
  PetDna generate({required PetSeed seed, required int dnaVersion}) {
    final rng = SeededRng(seed.value);

    // --- Palette: pleasant pastel/bright options (without "dirt")
    final base = hslToArgb(
      rng.doubleInRange(0, 360),
      rng.doubleInRange(0.45, 0.75),
      rng.doubleInRange(0.45, 0.62),
    );
    final secondary = hslToArgb(
      rng.doubleInRange(0, 360),
      rng.doubleInRange(0.30, 0.60),
      rng.doubleInRange(0.35, 0.55),
    );
    final accent = hslToArgb(
      rng.doubleInRange(0, 360),
      rng.doubleInRange(0.55, 0.90),
      rng.doubleInRange(0.55, 0.75),
    );

    final white = 0xFFFFFFFF;
    final nearWhite = 0xFFF8F8F8;
    final black = 0xFF000000;

    final belly = lerpColor(base, white, 0.35);
    final muzzle = lerpColor(belly, white, 0.15);
    final blush = lerpColor(accent, 0xFFFFB3C7, 0.55); // soft pink
    final sclera = nearWhite;
    final pupil = lerpColor(black, base, 0.10);
    final pattern = lerpColor(secondary, base, 0.30);

    final palette = PetColorPalette(
      base: ArgbColor(base),
      secondary: ArgbColor(secondary),
      accent: ArgbColor(accent),
      belly: ArgbColor(belly),
      muzzle: ArgbColor(muzzle),
      blush: ArgbColor(blush),
      eyeSclera: ArgbColor(sclera),
      pupil: ArgbColor(pupil),
      pattern: ArgbColor(pattern),
    );

    // --- Morphology: make the "creature" cuter
    final bodyShape = rng.pick(BodyShape.values);
    final earType = rng.pick(EarType.values);
    final pawType = rng.pick(PawType.values);

    // tail: rarely none, more often has
    final tailType = rng.pick([
      TailType.short,
      TailType.long,
      TailType.fluffy,
      TailType.curl,
      TailType.short,
      TailType.long,
      TailType.none,
    ]);

    final morphology = PetMorphology(
      bodyShape: bodyShape,
      headScale: rng.doubleInRange(1.08, 1.26),
      chubbiness: rng.doubleInRange(0.90, 1.22),
      earType: earType,
      earSize: rng.doubleInRange(0.85, 1.22),
      earAngle: rng.doubleInRange(-0.35, 0.35),
      pawType: pawType,
      limbLength: rng.doubleInRange(0.85, 1.20),
      limbThickness: rng.doubleInRange(0.85, 1.18),
      tailType: tailType,
      tailLength: rng.doubleInRange(0.70, 1.45),
      tailCurl: rng.doubleInRange(0.0, 0.70),
    );

    // --- Face: main source of "cuteness"
    final face = PetFaceDna(
      eyeType: rng.pick([EyeType.round, EyeType.oval, EyeType.sparkle, EyeType.sleepy]),
      eyeSize: rng.doubleInRange(0.92, 1.18),
      eyeSpacing: rng.doubleInRange(0.92, 1.15),
      eyeTilt: rng.doubleInRange(-0.20, 0.20),
      noseType: rng.pick(NoseType.values),
      mouthType: rng.pick([MouthType.smile, MouthType.kitty, MouthType.o, MouthType.grin]),
      cheekType: rng.pick([CheekType.blush, CheekType.blush, CheekType.none, CheekType.spots]),
      muzzleType: rng.pick([MuzzleType.oval, MuzzleType.puffy, MuzzleType.none]),
      muzzleSize: rng.doubleInRange(0.48, 0.78),
    );

    // --- Pattern: to make the creature more detailed
    final patternType = rng.pick([
      PatternType.none,
      PatternType.spots,
      PatternType.spots,
      PatternType.stripes,
      PatternType.speckles,
      PatternType.gradient,
    ]);

    final patternDna = PetPatternDna(
      patternType: patternType,
      density: rng.doubleInRange(0.22, 0.62),
      scale: rng.doubleInRange(0.80, 1.60),
      seedOffset: rng.intInRange(0, 1 << 31),
    );

    // --- Style: will affect the "fluffiness" in the painter
    final style = PetRenderStyle(
      outlineStrength: rng.doubleInRange(0.25, 0.50),
      shadowStrength: rng.doubleInRange(0.30, 0.60),
      highlightStrength: rng.doubleInRange(0.35, 0.70),
      blushStrength: rng.doubleInRange(0.20, 0.55),
      detailLevel: 1,
    );

    return PetDna(
      dnaVersion: dnaVersion,
      palette: palette,
      morphology: morphology,
      face: face,
      pattern: patternDna,
      style: style,
    );
  }
}
