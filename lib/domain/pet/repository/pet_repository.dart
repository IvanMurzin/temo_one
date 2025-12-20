import 'package:temo_one/domain/pet/value_object/pet_id.dart';

import '../../../../core/utils/result.dart';
import '../entity/pet.dart';

abstract interface class PetRepository {
  /// Returns null if pet not found.
  AsyncResult<Pet?> read(PetId id);

  AsyncResult<void> write(Pet pet);

  /// For future (debug/reset).
  AsyncResult<void> delete(PetId id);
}
