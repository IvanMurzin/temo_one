import "../../../domain/pet/entity/pet_dna.dart";

/// Maps PetDna (morphology/face/appearance) to sprite asset paths.
/// Uses deterministic index mapping from enum values.
class SpritePetAssets {
  static const int _bodyCount = 5;
  static const int _earsCount = 5;
  static const int _eyesCount = 5;
  static const int _mouthCount = 5;
  static const int _tailCount = 5;

  /// Body sprite from morphology.bodyShape
  static String body(PetDna dna) => _assetPath("body", dna.morphology.bodyShape.index % _bodyCount);

  /// Ears sprite from morphology.earType
  static String ears(PetDna dna) => _assetPath("ears", dna.morphology.earType.index % _earsCount);

  /// Eyes sprite from face.eyeType
  static String eyes(PetDna dna) => _assetPath("eyes", dna.face.eyeType.index % _eyesCount);

  /// Mouth sprite from face.mouthType
  static String mouth(PetDna dna) => _assetPath("mouth", dna.face.mouthType.index % _mouthCount);

  /// Tail sprite from morphology.tailType (returns null if TailType.none)
  static String? tail(PetDna dna) {
    final t = dna.morphology.tailType;
    if (t == TailType.none) return null;
    return _assetPath("tail", t.index % _tailCount);
  }

  static String _assetPath(String part, int index) => "assets/pet/$part/${part}_$index.png";
}
