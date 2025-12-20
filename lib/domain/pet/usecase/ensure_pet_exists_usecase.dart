import 'package:injectable/injectable.dart';
import 'package:temo_one/core/time/clock.dart';
import 'package:temo_one/core/utils/result.dart';
import 'package:temo_one/core/utils/usecase.dart';
import 'package:temo_one/domain/pet/entity/pet.dart';
import 'package:temo_one/domain/pet/repository/pet_repository.dart';
import 'package:temo_one/domain/pet/service/pet_dna_generator.dart';
import 'package:temo_one/domain/pet/service/pet_seed_generator.dart';
import 'package:temo_one/domain/pet/value_object/pet_id.dart';

@injectable
final class EnsurePetExistsUseCase implements UseCase<Result<Pet>, NoParams> {
  final PetRepository _repo;
  final PetSeedGenerator _seedGen;
  final PetDnaGenerator _dnaGen;
  final Clock _clock;

  EnsurePetExistsUseCase(this._repo, this._seedGen, this._dnaGen, this._clock);

  @override
  Future<Result<Pet>> call(NoParams input) async {
    final id = const PetId.primary();
    final existingRes = await _repo.read(id);

    return existingRes.when(
      ok: (petOrNull) async {
        if (petOrNull != null) return Result.ok(petOrNull);

        final now = _clock.now();
        final seed = _seedGen.generate().normalized();
        final dna = _dnaGen.generate(seed: seed, dnaVersion: 1);

        final pet = Pet(id: id, seed: seed, dna: dna, createdAt: now, lastSeenAt: now);

        final saved = await _repo.write(pet);
        return saved.map((_) => pet);
      },
      err: (f) async => Result.err(f),
    );
  }
}
