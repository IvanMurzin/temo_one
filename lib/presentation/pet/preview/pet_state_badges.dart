import "dart:math" as math;
import "dart:ui";

import "package:flutter/material.dart";

import "package:temo_one/domain/pet/entity/pet_states.dart";

class PetStateBadges extends StatefulWidget {
  final PetStates states;
  final bool enabled;

  const PetStateBadges({super.key, required this.states, required this.enabled});

  @override
  State<PetStateBadges> createState() => _PetStateBadgesState();
}

class _PetStateBadgesState extends State<PetStateBadges> with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200))..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  double _t(int v, {int start = 60}) {
    final x = (v - start) / (100 - start);
    return x.clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return const SizedBox.shrink();

    final hungry = _t(widget.states.hunger, start: 55);
    final dirty = _t(widget.states.dirtiness, start: 55);
    final sleepy = _t(widget.states.sleepiness, start: 60);

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = _c.value * math.pi * 2;
          return Stack(
            children: [
              // Hungry: small bubble near face (closer to pet)
              _HungryBubble(
                visible: hungry > 0,
                alignment: const Alignment(0.22, -0.18), // ближе к мордочке
                phase: _c.value,
                intensity: hungry,
              ),

              // Sleepy: small bubble near face (closer to pet)
              _SleepyBubble(
                visible: sleepy > 0,
                alignment: const Alignment(-0.22, -0.18), // слева у мордочки
                phase: _c.value,
                intensity: sleepy,
              ),

              // Dirty: particles + small badge near bottom
              if (dirty > 0) ...[
                Positioned.fill(
                  child: CustomPaint(
                    painter: _DirtyParticlesPainter(phase: _c.value, intensity: dirty),
                  ),
                ),
                // Flies above head (black dots)
                Positioned.fill(
                  child: CustomPaint(
                    painter: _FliesPainter(phase: _c.value, intensity: dirty),
                  ),
                ),
                _Badge(
                  visible: true,
                  alignment: const Alignment(0.0, 0.55),
                  floatY: math.sin(t * 1.2 + 0.8) * (4 + 6 * dirty),
                  floatX: 0,
                  scalePulse: 1.0 + 0.03 * dirty * (0.5 + 0.5 * math.sin(t * 1.9)),
                  color: const Color(0xFF8AA38B),
                  icon: Icons.cleaning_services_rounded,
                  label: "Dirty",
                  intensity: dirty,
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final bool visible;
  final Alignment alignment;
  final double floatX;
  final double floatY;
  final double scalePulse;
  final Color color;
  final IconData icon;
  final String label;
  final double intensity;

  const _Badge({
    required this.visible,
    required this.alignment,
    required this.floatX,
    required this.floatY,
    required this.scalePulse,
    required this.color,
    required this.icon,
    required this.label,
    required this.intensity,
  });

  @override
  Widget build(BuildContext context) {
    final show = visible;

    return Align(
      alignment: alignment,
      child: AnimatedOpacity(
        opacity: show ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: AnimatedScale(
          scale: show ? scalePulse : 0.92,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          child: Transform.translate(
            offset: Offset(floatX, floatY),
            child: _GlassChip(
              tint: color,
              intensity: intensity,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 18, color: Colors.white.withValues(alpha: 0.92)),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.92),
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassChip extends StatelessWidget {
  final Widget child;
  final Color tint;
  final double intensity;

  const _GlassChip({required this.child, required this.tint, required this.intensity});

  @override
  Widget build(BuildContext context) {
    final a = (0.10 + 0.18 * intensity).clamp(0.10, 0.26);

    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                tint.withValues(alpha: a),
                Colors.white.withValues(alpha: 0.06),
              ],
            ),
            border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
            boxShadow: [
              BoxShadow(
                blurRadius: 18,
                spreadRadius: 0,
                offset: const Offset(0, 10),
                color: Colors.black.withValues(alpha: 0.12),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _DirtyParticlesPainter extends CustomPainter {
  final double phase; // 0..1
  final double intensity;

  _DirtyParticlesPainter({required this.phase, required this.intensity});

  @override
  void paint(Canvas canvas, Size size) {
    final t = phase * math.pi * 2;

    // зона вокруг питомца (примерно)
    final center = Offset(size.width * 0.5, size.height * 0.58);
    final areaW = size.width * 0.62;
    final areaH = size.height * 0.62;

    final n = (10 + 18 * intensity).round().clamp(10, 28);

    final dot = Paint()
      ..color = Colors.black.withValues(alpha: (0.06 + 0.08 * intensity).clamp(0.06, 0.14))
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    for (int i = 0; i < n; i++) {
      final a = i * (math.pi * 2 / n) + t * (0.25 + 0.35 * intensity);
      final r = (0.18 + 0.45 * (i / n)) * (0.65 + 0.35 * math.sin(t + i));
      final x = center.dx + math.cos(a) * areaW * r * 0.35;
      final y = center.dy + math.sin(a * 0.9) * areaH * r * 0.25;

      final rr = (2.0 + 3.0 * intensity) * (0.7 + 0.3 * math.sin(t * 1.7 + i));
      canvas.drawCircle(Offset(x, y), rr, dot);
    }
  }

  @override
  bool shouldRepaint(covariant _DirtyParticlesPainter oldDelegate) {
    return oldDelegate.phase != phase || oldDelegate.intensity != intensity;
  }
}

class _FliesPainter extends CustomPainter {
  final double phase; // 0..1
  final double intensity; // 0..1

  _FliesPainter({required this.phase, required this.intensity});

  @override
  void paint(Canvas canvas, Size size) {
    final t = phase * math.pi * 2;

    // Позиция над головой (примерно)
    final center = Offset(size.width * 0.50, size.height * 0.25);

    final n = (2 + 4 * intensity).round().clamp(2, 6);

    final dot = Paint()
      ..color = Colors.black.withValues(alpha: (0.55 + 0.25 * intensity).clamp(0.55, 0.85))
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2);

    for (int i = 0; i < n; i++) {
      final a = (i * (math.pi * 2 / n)) + t * (0.9 + 0.6 * intensity);
      final r = (10 + 14 * intensity) + 4 * math.sin(t * 1.7 + i);
      final x = center.dx + math.cos(a) * r;
      final y = center.dy + math.sin(a * 0.9) * (r * 0.65);

      // маленькое "дрожание"
      final jx = math.cos(t * 3.1 + i) * (1.0 + 1.5 * intensity);
      final jy = math.sin(t * 2.7 + i * 0.7) * (1.0 + 1.5 * intensity);

      final rr = (2.0 + 1.2 * intensity) * (0.85 + 0.15 * math.sin(t * 2.0 + i));
      canvas.drawCircle(Offset(x + jx, y + jy), rr, dot);
    }
  }

  @override
  bool shouldRepaint(covariant _FliesPainter oldDelegate) {
    return oldDelegate.phase != phase || oldDelegate.intensity != intensity;
  }
}

class _HungryBubble extends StatelessWidget {
  final bool visible;
  final Alignment alignment;
  final double phase; // 0..1
  final double intensity;

  const _HungryBubble({
    required this.visible,
    required this.alignment,
    required this.phase,
    required this.intensity,
  });

  @override
  Widget build(BuildContext context) {
    final show = visible;

    // лёгкое "дыхание/покачивание"
    final t = phase * math.pi * 2;
    final dx = math.cos(t * 0.9) * (2 + 4 * intensity);
    final dy = math.sin(t * 1.1) * (2 + 4 * intensity);
    final rot = math.sin(t * 0.7) * (0.04 + 0.04 * intensity);

    // анимированные точки "..."
    final dotsCount = 1 + ((phase * 3) % 3).floor(); // 1..3
    final dots = "." * dotsCount;

    return Align(
      alignment: alignment,
      child: AnimatedOpacity(
        opacity: show ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: AnimatedScale(
          scale: show ? 1.0 : 0.92,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          child: Transform.translate(
            offset: Offset(dx, dy),
            child: Transform.rotate(
              angle: rot,
              child: _SpeechBubble(
                intensity: intensity,
                tint: const Color(0xFFFFC76A),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.restaurant_rounded,
                      size: 18,
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      dots,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.90),
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SleepyBubble extends StatelessWidget {
  final bool visible;
  final Alignment alignment;
  final double phase; // 0..1
  final double intensity;

  const _SleepyBubble({
    required this.visible,
    required this.alignment,
    required this.phase,
    required this.intensity,
  });

  @override
  Widget build(BuildContext context) {
    final show = visible;

    final t = phase * math.pi * 2;
    final dx = math.cos(t * 0.8 + 0.6) * (2 + 4 * intensity);
    final dy = math.sin(t * 1.0 + 0.2) * (2 + 5 * intensity);
    final rot = math.sin(t * 0.55 + 0.8) * (0.035 + 0.035 * intensity);

    // z / zz / zzz
    final zCount = 1 + ((phase * 3) % 3).floor();
    final zzz = "z" * zCount;

    return Align(
      alignment: alignment,
      child: AnimatedOpacity(
        opacity: show ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: AnimatedScale(
          scale: show ? 1.0 : 0.92,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          child: Transform.translate(
            offset: Offset(dx, dy),
            child: Transform.rotate(
              angle: rot,
              child: _SpeechBubble(
                intensity: intensity,
                tint: const Color(0xFF7E8BFF),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.bedtime_rounded,
                      size: 18,
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      zzz,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.90),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SpeechBubble extends StatelessWidget {
  final Widget child;
  final double intensity;
  final Color tint;

  const _SpeechBubble({required this.child, required this.intensity, required this.tint});

  @override
  Widget build(BuildContext context) {
    final a = (0.12 + 0.18 * intensity).clamp(0.12, 0.28);

    return ClipPath(
      clipper: _SpeechBubbleClipper(),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                tint.withValues(alpha: a),
                Colors.white.withValues(alpha: 0.06),
              ],
            ),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            boxShadow: [
              BoxShadow(
                blurRadius: 18,
                offset: const Offset(0, 10),
                color: Colors.black.withValues(alpha: 0.14),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _SpeechBubbleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size s) {
    final r = 14.0;
    final rect = Rect.fromLTWH(0, 0, s.width, s.height - 7);
    final rr = RRect.fromRectAndRadius(rect, Radius.circular(r));

    // хвостик (вниз-влево) — направлен к питомцу
    final tailW = 12.0;
    final tailH = 9.0;
    final tailX = s.width * 0.28;

    final p = Path()..addRRect(rr);
    p.moveTo(tailX, rect.bottom);
    p.lineTo(tailX - tailW * 0.55, rect.bottom + tailH);
    p.lineTo(tailX + tailW * 0.55, rect.bottom);
    p.close();

    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
