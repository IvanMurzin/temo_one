import '../entity/pet_dna.dart';
import '../value_object/pet_seed.dart';

abstract interface class PetDnaGenerator {
  PetDna generate({required PetSeed seed, required int dnaVersion});
}
