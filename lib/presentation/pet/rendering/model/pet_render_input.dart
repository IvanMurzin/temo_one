import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "package:temo_one/domain/pet/entity/pet_states.dart";
import "package:temo_one/presentation/pet/rendering/anim/pet_anim_params.dart";

class PetRenderInput {
  final PetDna dna;
  final PetStates states;
  final EquippedCosmetics cosmetics;
  final PetAnimParams anim;

  const PetRenderInput({
    required this.dna,
    required this.states,
    required this.cosmetics,
    required this.anim,
  });
}
