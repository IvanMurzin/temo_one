import 'dart:math';

final class SeededRng {
  final Random _r;

  SeededRng(int seed) : _r = Random(seed);

  int nextInt(int max) => _r.nextInt(max);
  double nextDouble() => _r.nextDouble();
  bool nextBool() => _r.nextBool();

  int intInRange(int minInclusive, int maxExclusive) {
    final span = maxExclusive - minInclusive;
    return minInclusive + _r.nextInt(span);
  }

  double doubleInRange(double min, double max) {
    return min + (max - min) * _r.nextDouble();
  }

  T pick<T>(List<T> values) => values[_r.nextInt(values.length)];
}
