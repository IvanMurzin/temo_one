/// Type of pet reaction animation.
enum PetReactionKind { feed, clean, play }

/// Presentation-only model representing a pet reaction to an action.
/// Used to trigger micro-move animations and FX overlays.
class PetReaction {
  /// Unique token to ensure animation restart even for identical reactions.
  final int token;

  /// Type of reaction.
  final PetReactionKind kind;

  /// Reaction intensity in range [0.0, 1.0].
  final double intensity;

  const PetReaction({required this.token, required this.kind, required this.intensity});
}
