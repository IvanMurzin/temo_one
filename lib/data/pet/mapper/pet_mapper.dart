import 'package:injectable/injectable.dart';
import 'package:temo_one/domain/pet/entity/pet.dart';
import 'package:temo_one/domain/pet/entity/pet_cosmetics.dart';
import 'package:temo_one/domain/pet/entity/pet_dna.dart';
import 'package:temo_one/domain/pet/entity/pet_lifecycle.dart';
import 'package:temo_one/domain/pet/entity/pet_states.dart';
import 'package:temo_one/domain/pet/value_object/argb_color.dart';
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
        sleepiness: dto.states.sleepiness,
        happiness: dto.states.happiness,
        energy: dto.states.energy,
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
        neck: dto.cosmetics.neck == null ? null : CosmeticItemId(dto.cosmetics.neck!),
        back: dto.cosmetics.back == null ? null : CosmeticItemId(dto.cosmetics.back!),
        hand: dto.cosmetics.hand == null ? null : CosmeticItemId(dto.cosmetics.hand!),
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
        sleepiness: pet.states.sleepiness,
        happiness: pet.states.happiness,
        energy: pet.states.energy,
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
        neck: pet.cosmetics.neck?.value,
        back: pet.cosmetics.back?.value,
        hand: pet.cosmetics.hand?.value,
      ),
    );
  }

  // ---- DNA ----

  PetDna _dnaToDomain(PetDnaDto dto) => PetDna(
    dnaVersion: dto.dnaVersion,
    palette: PetColorPalette(
      base: ArgbColor(dto.palette.base),
      secondary: ArgbColor(dto.palette.secondary),
      accent: ArgbColor(dto.palette.accent),
      belly: ArgbColor(dto.palette.belly),
      muzzle: ArgbColor(dto.palette.muzzle),
      blush: ArgbColor(dto.palette.blush),
      eyeSclera: ArgbColor(dto.palette.eyeSclera),
      pupil: ArgbColor(dto.palette.pupil),
      pattern: ArgbColor(dto.palette.pattern),
    ),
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
    pattern: PetPatternDna(
      patternType: _enumByName(PatternType.values, dto.pattern.patternType, PatternType.none),
      density: dto.pattern.density,
      scale: dto.pattern.scale,
      seedOffset: dto.pattern.seedOffset,
    ),
    style: PetRenderStyle(
      outlineStrength: dto.style.outlineStrength,
      shadowStrength: dto.style.shadowStrength,
      highlightStrength: dto.style.highlightStrength,
      blushStrength: dto.style.blushStrength,
      detailLevel: dto.style.detailLevel,
    ),
  );

  PetDnaDto _dnaToDto(PetDna dna) => PetDnaDto(
    dnaVersion: dna.dnaVersion,
    palette: PetColorPaletteDto(
      base: dna.palette.base.value,
      secondary: dna.palette.secondary.value,
      accent: dna.palette.accent.value,
      belly: dna.palette.belly.value,
      muzzle: dna.palette.muzzle.value,
      blush: dna.palette.blush.value,
      eyeSclera: dna.palette.eyeSclera.value,
      pupil: dna.palette.pupil.value,
      pattern: dna.palette.pattern.value,
    ),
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
    pattern: PetPatternDnaDto(
      patternType: dna.pattern.patternType.name,
      density: dna.pattern.density,
      scale: dna.pattern.scale,
      seedOffset: dna.pattern.seedOffset,
    ),
    style: PetRenderStyleDto(
      outlineStrength: dna.style.outlineStrength,
      shadowStrength: dna.style.shadowStrength,
      highlightStrength: dna.style.highlightStrength,
      blushStrength: dna.style.blushStrength,
      detailLevel: dna.style.detailLevel,
    ),
  );

  PetId _petIdFromString(String v) => v == 'primary' ? const PetId.primary() : PetId.custom(v);

  T _enumByName<T extends Enum>(List<T> values, String name, T fallback) {
    try {
      return values.byName(name);
    } catch (_) {
      return fallback;
    }
  }
}
