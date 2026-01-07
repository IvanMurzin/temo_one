import 'package:injectable/injectable.dart';
import 'package:temo_one/domain/pet/entity/pet.dart';
import 'package:temo_one/domain/pet/entity/pet_appearance.dart';
import 'package:temo_one/domain/pet/entity/pet_cosmetics.dart';
import 'package:temo_one/domain/pet/entity/pet_dna.dart';
import 'package:temo_one/domain/pet/entity/pet_lifecycle.dart';
import 'package:temo_one/domain/pet/entity/pet_states.dart';
import 'package:temo_one/domain/pet/value_object/pet_id.dart';
import 'package:temo_one/domain/pet/value_object/pet_seed.dart';

import '../dto/pet_dto.dart';

@lazySingleton
class PetMapper {
  Pet toDomain(PetDto dto) {
    return Pet(
      schemaVersion: dto.schemaVersion,
      id: _petIdFromString(dto.id),
      seed: PetSeed(dto.seed),
      dna: _dnaToDomain(dto.dna),
      createdAt: dto.createdAt,
      lastSeenAt: dto.lastSeenAt,
      states: PetStates(
        hunger: dto.states.hunger,
        dirtiness: dto.states.dirtiness,
        boredom: dto.states.boredom,
        isSick: dto.states.isSick,
      ),
      lifecycle: PetLifecycle(
        status: _enumByName(
          PetLifecycleStatus.values,
          dto.lifecycle.status,
          PetLifecycleStatus.active,
        ),
        awaySince: dto.lifecycle.awaySince,
        returnsCount: dto.lifecycle.returnsCount,
      ),
      cosmetics: EquippedCosmetics(
        head: dto.cosmetics.head == null ? null : CosmeticItemId(dto.cosmetics.head!),
        face: dto.cosmetics.face == null ? null : CosmeticItemId(dto.cosmetics.face!),
        back: dto.cosmetics.back == null ? null : CosmeticItemId(dto.cosmetics.back!),
        paws: dto.cosmetics.paws == null ? null : CosmeticItemId(dto.cosmetics.paws!),
        hand: dto.cosmetics.hand == null ? null : CosmeticItemId(dto.cosmetics.hand!),
        neck: dto.cosmetics.neck == null ? null : CosmeticItemId(dto.cosmetics.neck!),
      ),
    );
  }

  PetDto toDto(Pet pet) {
    return PetDto(
      schemaVersion: pet.schemaVersion,
      id: pet.id.asString,
      seed: pet.seed.value,
      dna: _dnaToDto(pet.dna),
      createdAt: pet.createdAt,
      lastSeenAt: pet.lastSeenAt,
      states: PetStatesDto(
        hunger: pet.states.hunger,
        dirtiness: pet.states.dirtiness,
        boredom: pet.states.boredom,
        isSick: pet.states.isSick,
      ),
      lifecycle: PetLifecycleDto(
        status: pet.lifecycle.status.name,
        awaySince: pet.lifecycle.awaySince,
        returnsCount: pet.lifecycle.returnsCount,
      ),
      cosmetics: EquippedCosmeticsDto(
        head: pet.cosmetics.head?.value,
        face: pet.cosmetics.face?.value,
        back: pet.cosmetics.back?.value,
        paws: pet.cosmetics.paws?.value,
        hand: pet.cosmetics.hand?.value,
        neck: pet.cosmetics.neck?.value,
      ),
    );
  }

  // ---- DNA ----

  PetDna _dnaToDomain(PetDnaDto dto) {
    return PetDna(
      dnaVersion: dto.dnaVersion,
      morphology: PetMorphology(
        bodyShape: _enumByName(BodyShape.values, dto.morphology.bodyShape, BodyShape.blob),
        headScale: dto.morphology.headScale,
        chubbiness: dto.morphology.chubbiness,
        earType: _enumByName(EarType.values, dto.morphology.earType, EarType.triangle),
        earSize: dto.morphology.earSize,
        earAngle: dto.morphology.earAngle,
        pawType: _enumByName(PawType.values, dto.morphology.pawType, PawType.simple),
        limbLength: dto.morphology.limbLength,
        limbThickness: dto.morphology.limbThickness,
        tailType: _enumByName(TailType.values, dto.morphology.tailType, TailType.short),
        tailLength: dto.morphology.tailLength,
        tailCurl: dto.morphology.tailCurl,
      ),
      face: PetFaceDna(
        eyeType: _enumByName(EyeType.values, dto.face.eyeType, EyeType.round),
        eyeSize: dto.face.eyeSize,
        eyeSpacing: dto.face.eyeSpacing,
        eyeTilt: dto.face.eyeTilt,
        noseType: _enumByName(NoseType.values, dto.face.noseType, NoseType.dot),
        mouthType: _enumByName(MouthType.values, dto.face.mouthType, MouthType.smile),
        cheekType: _enumByName(CheekType.values, dto.face.cheekType, CheekType.blush),
        muzzleType: _enumByName(MuzzleType.values, dto.face.muzzleType, MuzzleType.oval),
        muzzleSize: dto.face.muzzleSize,
      ),
      appearance: PetAppearance(
        paletteId: dto.appearance.paletteId,
        patternId: dto.appearance.patternId,
        appearanceSeed: dto.appearance.appearanceSeed,
        blushId: dto.appearance.blushId,
        styleVersion: dto.appearance.styleVersion,
      ),
    );
  }

  PetDnaDto _dnaToDto(PetDna dna) {
    return PetDnaDto(
      dnaVersion: dna.dnaVersion,
      morphology: PetMorphologyDto(
        bodyShape: dna.morphology.bodyShape.name,
        headScale: dna.morphology.headScale,
        chubbiness: dna.morphology.chubbiness,
        earType: dna.morphology.earType.name,
        earSize: dna.morphology.earSize,
        earAngle: dna.morphology.earAngle,
        pawType: dna.morphology.pawType.name,
        limbLength: dna.morphology.limbLength,
        limbThickness: dna.morphology.limbThickness,
        tailType: dna.morphology.tailType.name,
        tailLength: dna.morphology.tailLength,
        tailCurl: dna.morphology.tailCurl,
      ),
      face: PetFaceDnaDto(
        eyeType: dna.face.eyeType.name,
        eyeSize: dna.face.eyeSize,
        eyeSpacing: dna.face.eyeSpacing,
        eyeTilt: dna.face.eyeTilt,
        noseType: dna.face.noseType.name,
        mouthType: dna.face.mouthType.name,
        cheekType: dna.face.cheekType.name,
        muzzleType: dna.face.muzzleType.name,
        muzzleSize: dna.face.muzzleSize,
      ),
      appearance: PetAppearanceDto(
        paletteId: dna.appearance.paletteId,
        patternId: dna.appearance.patternId,
        appearanceSeed: dna.appearance.appearanceSeed,
        blushId: dna.appearance.blushId,
        styleVersion: dna.appearance.styleVersion,
      ),
    );
  }

  PetId _petIdFromString(String v) => v == 'primary' ? const PetId.primary() : PetId.custom(v);

  T _enumByName<T extends Enum>(List<T> values, String name, T fallback) {
    try {
      return values.byName(name);
    } catch (_) {
      return fallback;
    }
  }
}
