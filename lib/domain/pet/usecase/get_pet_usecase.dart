import 'package:injectable/injectable.dart';
import 'package:temo_one/core/utils/usecase.dart';

import '../../../../core/utils/result.dart';
import '../entity/pet.dart';
import '../repository/pet_repository.dart';
import '../value_object/pet_id.dart';

@injectable
final class GetPetUseCase implements UseCase<Result<Pet>, PetId> {
  final PetRepository _repo;

  GetPetUseCase(this._repo);

  @override
  Future<Result<Pet>> call(PetId id) async {
    final res = await _repo.read(id);
    return res
        .map((petOrNull) {
          if (petOrNull == null) {
            throw StateError('Pet not found');
          }
          return petOrNull;
        })
        .fold((pet) => Result.ok(pet), (f) => Result.err(f));
  }
}
