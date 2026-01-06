import "dart:math" as math;

import "package:flutter/foundation.dart";
import "package:flutter/material.dart";

import "../reactions/pet_reaction.dart";

/// Overlay widget that displays animated FX (hearts, bubbles, stars) for pet reactions.
/// Positioned relative to pet head center.
class PetReactionFxOverlay extends StatelessWidget {
  final ValueListenable<PetReaction?> reaction;
  final Offset anchorOffset;

  /// Default offset from center of SpritePetView (280x280) to pet head.
  static const Offset defaultAnchorOffset = Offset(60, -60);

  const PetReactionFxOverlay({
    super.key,
    required this.reaction,
    this.anchorOffset = defaultAnchorOffset,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PetReaction?>(
      valueListenable: reaction,
      builder: (context, reaction, _) {
        if (reaction == null) {
          return const SizedBox.shrink();
        }

        // Transform.translate positions FX relative to center of Stack (which aligns with SpritePetView center).
        // Key(token) ensures animation restart even for identical reactions.
        return Transform.translate(
          offset: anchorOffset,
          child: _FxBurst(
            key: ValueKey(reaction.token),
            kind: reaction.kind,
            intensity: reaction.intensity,
          ),
        );
      },
    );
  }
}

class _FxBurst extends StatefulWidget {
  final PetReactionKind kind;
  final double intensity;

  const _FxBurst({super.key, required this.kind, required this.intensity});

  @override
  State<_FxBurst> createState() => _FxBurstState();
}

class _FxBurstState extends State<_FxBurst> with SingleTickerProviderStateMixin {
  static const Duration _animationDuration = Duration(milliseconds: 1400);
  static const double _fadeInEnd = 0.12;
  static const double _fadeOutStart = 0.35;
  static const double _fadeOutDuration = 1.0 - _fadeOutStart;

  late final AnimationController _controller;
  bool _isDone = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _animationDuration)
      ..addStatusListener(_onAnimationStatusChanged)
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onAnimationStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      setState(() => _isDone = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isDone) {
      return const SizedBox.shrink();
    }

    final intensity = widget.intensity.clamp(0.0, 1.0);

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final progress = _controller.value;
          final t = Curves.easeOutCubic.transform(progress);
          final opacity = _calculateOpacity(progress);

          final content = _buildContent(t, opacity, intensity);

          return Opacity(opacity: opacity, child: content);
        },
      ),
    );
  }

  /// Calculates opacity with fade-in (0..0.12) and fade-out (0.35..1.0).
  double _calculateOpacity(double progress) {
    final fadeIn = (progress / _fadeInEnd).clamp(0.0, 1.0);
    final fadeOut = (1.0 - ((progress - _fadeOutStart) / _fadeOutDuration).clamp(0.0, 1.0));
    return (fadeIn * fadeOut).clamp(0.0, 1.0);
  }

  Widget _buildContent(double t, double opacity, double intensity) {
    switch (widget.kind) {
      case PetReactionKind.feed:
        return _Hearts(t: t, opacity: opacity, intensity: intensity);
      case PetReactionKind.clean:
        return _Bubbles(t: t, opacity: opacity, intensity: intensity);
      case PetReactionKind.play:
        return _Stars(t: t, opacity: opacity, intensity: intensity);
    }
  }
}

class _Hearts extends StatelessWidget {
  final double t;
  final double opacity;
  final double intensity;

  const _Hearts({required this.t, required this.opacity, required this.intensity});

  @override
  Widget build(BuildContext context) {
    final n = (3 + (3 * intensity)).round().clamp(3, 6);
    return SizedBox(
      width: 120,
      height: 90,
      child: Stack(
        children: List.generate(n, (i) {
          final a = (i / n) * math.pi * 2;
          final dx = math.cos(a) * (16 + 10 * intensity) * t;
          final dy = -(18 + 18 * intensity) * t - (i * 4);
          final s = (0.9 + 0.25 * intensity) * (1.0 - i * 0.05);
          return Transform.translate(
            offset: Offset(dx, dy),
            child: Transform.scale(
              scale: s,
              child: Icon(
                Icons.favorite,
                size: 18,
                color: Colors.pinkAccent.withValues(alpha: 0.85),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _Bubbles extends StatelessWidget {
  final double t;
  final double opacity;
  final double intensity;

  const _Bubbles({required this.t, required this.opacity, required this.intensity});

  @override
  Widget build(BuildContext context) {
    final n = (6 + (6 * intensity)).round().clamp(6, 12);
    return SizedBox(
      width: 140,
      height: 110,
      child: Stack(
        children: List.generate(n, (i) {
          final dx = (i.isEven ? -1 : 1) * (12 + 18 * intensity) * math.sin((t * 2 + i) * 1.1);
          final dy = -(30 + 28 * intensity) * t - i * 3;
          final r = (4 + 5 * intensity) * (0.8 + 0.2 * math.sin(i + t * 4));
          return Transform.translate(
            offset: Offset(dx, dy),
            child: Container(
              width: r * 2,
              height: r * 2,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.18),
                border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _Stars extends StatelessWidget {
  final double t;
  final double opacity;
  final double intensity;

  const _Stars({required this.t, required this.opacity, required this.intensity});

  @override
  Widget build(BuildContext context) {
    final n = (5 + (5 * intensity)).round().clamp(5, 10);
    return SizedBox(
      width: 140,
      height: 100,
      child: Stack(
        children: List.generate(n, (i) {
          final a = (i / n) * math.pi * 2;
          final dx = math.cos(a) * (22 + 14 * intensity) * t;
          final dy = math.sin(a) * (10 + 8 * intensity) * t - (18 + 10 * intensity) * t;
          final s = (0.85 + 0.25 * intensity) * (1.0 - i * 0.04);
          return Transform.translate(
            offset: Offset(dx, dy),
            child: Transform.scale(
              scale: s,
              child: Icon(Icons.star_rounded, size: 18, color: Colors.amber.withValues(alpha: 0.9)),
            ),
          );
        }),
      ),
    );
  }
}
