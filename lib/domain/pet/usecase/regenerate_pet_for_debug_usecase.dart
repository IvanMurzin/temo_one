import 'package:injectable/injectable.dart';
import 'package:temo_one/core/utils/usecase.dart';

import '../../../../core/time/clock.dart';
import '../../../../core/utils/result.dart';
import '../entity/pet.dart';
import '../repository/pet_repository.dart';
import '../service/pet_dna_generator.dart';
import '../service/pet_seed_generator.dart';
import '../value_object/pet_id.dart';

@injectable
final class RegeneratePetForDebugUseCase implements UseCase<Result<Pet>, NoParams> {
  final PetRepository _repo;
  final PetSeedGenerator _seedGen;
  final PetDnaGenerator _dnaGen;
  final Clock _clock;

  RegeneratePetForDebugUseCase(this._repo, this._seedGen, this._dnaGen, this._clock);

  @override
  Future<Result<Pet>> call(NoParams input) async {
    final id = const PetId.primary();
    final now = _clock.now();
    final seed = _seedGen.generate().normalized();
    final dna = _dnaGen.generate(seed: seed, dnaVersion: 1);

    final pet = Pet(id: id, seed: seed, dna: dna, createdAt: now, lastSeenAt: now);

    final saved = await _repo.write(pet);
    return saved.map((_) => pet);
  }
}
