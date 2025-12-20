import 'package:injectable/injectable.dart';
import 'package:temo_one/core/utils/usecase.dart';

import '../../../../core/utils/result.dart';
import '../entity/pet.dart';
import '../repository/pet_repository.dart';

@injectable
final class SavePetUseCase implements UseCase<Result<void>, Pet> {
  final PetRepository _repo;

  SavePetUseCase(this._repo);

  @override
  Future<Result<void>> call(Pet pet) => _repo.write(pet);
}
