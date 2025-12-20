import 'package:injectable/injectable.dart';
import 'package:temo_one/core/utils/usecase.dart';

import '../../../../core/utils/result.dart';
import '../entity/pet.dart';
import '../entity/pet_states.dart';
import '../repository/pet_repository.dart';

class SetPetStatesParams {
  final Pet pet;
  final PetStates states;

  const SetPetStatesParams({required this.pet, required this.states});
}

@injectable
final class SetPetStatesUseCase implements UseCase<Result<Pet>, SetPetStatesParams> {
  final PetRepository _repo;

  SetPetStatesUseCase(this._repo);

  @override
  Future<Result<Pet>> call(SetPetStatesParams p) async {
    final updated = p.pet.copyWith(states: p.states);
    final saved = await _repo.write(updated);
    return saved.map((_) => updated);
  }
}
