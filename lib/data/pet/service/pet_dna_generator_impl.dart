import 'package:injectable/injectable.dart';
import 'package:temo_one/core/random/seeded_rng.dart';
import 'package:temo_one/domain/pet/entity/pet_appearance.dart';
import 'package:temo_one/domain/pet/entity/pet_dna.dart';
import 'package:temo_one/domain/pet/service/pet_dna_generator.dart';
import 'package:temo_one/domain/pet/value_object/pet_seed.dart';

@LazySingleton(as: PetDnaGenerator)
class PetDnaGeneratorImpl implements PetDnaGenerator {
  @override
  PetDna generate({required PetSeed seed, required int dnaVersion}) {
    final rng = SeededRng(seed.value);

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

    // --- Appearance: palette ID, pattern ID, blush, style version
    final appearanceSeed = rng.intInRange(0, 1 << 31);
    final paletteId = (seed.value ^ appearanceSeed).abs() % 256;
    
    // Pattern ID: pick pattern type and convert to ID
    final patternType = rng.pick([
      PatternType.none,
      PatternType.spots,
      PatternType.spots,
      PatternType.stripes,
      PatternType.speckles,
      PatternType.gradient,
    ]);
    final patternId = patternType == PatternType.none ? 0 : patternType.index;
    
    final blushId = face.cheekType == CheekType.none ? 0 : face.cheekType.index;

    final appearance = PetAppearance(
      paletteId: paletteId,
      patternId: patternId,
      appearanceSeed: appearanceSeed,
      blushId: blushId,
      styleVersion: 1,
    );

    return PetDna(
      dnaVersion: dnaVersion,
      morphology: morphology,
      face: face,
      appearance: appearance,
    );
  }
}
