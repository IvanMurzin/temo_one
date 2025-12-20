import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:temo_one/domain/pet/service/pet_seed_generator.dart';
import 'package:temo_one/domain/pet/value_object/pet_seed.dart';

@LazySingleton(as: PetSeedGenerator)
class PetSeedGeneratorImpl implements PetSeedGenerator {
  final Random _r;

  PetSeedGeneratorImpl() : _r = Random.secure();

  @override
  PetSeed generate() {
    // 31-bit to be convenient/without sign
    final v = _r.nextInt(1 << 31);
    return PetSeed(v);
  }
}
