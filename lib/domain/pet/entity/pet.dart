import 'package:freezed_annotation/freezed_annotation.dart';

import '../value_object/pet_id.dart';
import '../value_object/pet_seed.dart';
import 'pet_cosmetics.dart';
import 'pet_dna.dart';
import 'pet_lifecycle.dart';
import 'pet_states.dart';

part 'pet.freezed.dart';

@freezed
abstract class Pet with _$Pet {
  const Pet._();

  const factory Pet({
    @Default(1) int schemaVersion,

    @Default(PetId.primary()) PetId id,

    /// Seed needed for "history" and debugging, but visual fix via saved DNA.
    required PetSeed seed,

    /// Saved DNA — to not change pet schema version in the future.
    required PetDna dna,

    required DateTime createdAt,
    required DateTime lastSeenAt,

    @Default(PetStates()) PetStates states,
    @Default(PetLifecycle()) PetLifecycle lifecycle,
    @Default(EquippedCosmetics()) EquippedCosmetics cosmetics,
  }) = _Pet;
}
