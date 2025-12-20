/// Golden seeds for future golden test generation.
/// These seeds produce deterministic, visually distinct pets for testing.
///
/// Usage: Use these seeds when generating test pets to ensure consistent
/// visual output across test runs.
///
/// Note: Do NOT add actual golden tests yet (per project rules).
/// This file is a placeholder for future test infrastructure.
abstract final class GoldenSeeds {
  /// Default/standard pet appearance
  static const int standard = 12345;

  /// Minimal features (small head, simple body)
  static const int minimal = 54321;

  /// Maximal features (large head, complex patterns)
  static const int maximal = 98765;

  /// High contrast colors
  static const int highContrast = 11111;

  /// Low contrast / subtle colors
  static const int lowContrast = 99999;

  /// All seeds in a list for iteration
  static const List<int> all = [standard, minimal, maximal, highContrast, lowContrast];
}
