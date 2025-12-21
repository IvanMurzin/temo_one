import "dart:async";
import "dart:math";

import "package:flutter/material.dart";
import "package:temo_one/core/di/injection.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet.dart";
import "package:temo_one/presentation/pet/rendering/anim/pet_anim_params.dart";
import "package:temo_one/presentation/pet/rendering/model/pet_render_input.dart";
import "package:temo_one/presentation/pet/rendering/pet_renderer.dart";

class PetCanvas extends StatefulWidget {
  final Pet pet;
  final GameConfig config;
  final bool animationsEnabled;

  const PetCanvas({
    super.key,
    required this.pet,
    required this.config,
    this.animationsEnabled = true,
  });

  @override
  State<PetCanvas> createState() => _PetCanvasState();
}

class _PetCanvasState extends State<PetCanvas> with TickerProviderStateMixin {
  late final PetRenderer _renderer;

  late final AnimationController _idle;
  late final AnimationController _blink;

  Timer? _blinkTimer;

  @override
  void initState() {
    super.initState();
    _renderer = getIt<PetRenderer>();

    _idle = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));
    _blink = AnimationController(vsync: this, duration: const Duration(milliseconds: 140))
      ..value = 0.0;

    if (widget.animationsEnabled) {
      _idle.repeat(reverse: true);
      _scheduleBlink();
    }
  }

  @override
  void didUpdateWidget(covariant PetCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pet.seed.value != widget.pet.seed.value && widget.animationsEnabled) {
      _scheduleBlink();
    }

    // Handle animationsEnabled changes
    if (oldWidget.animationsEnabled != widget.animationsEnabled) {
      if (widget.animationsEnabled) {
        _idle.repeat(reverse: true);
        _scheduleBlink();
      } else {
        _idle.stop();
        _idle.reset();
        _blinkTimer?.cancel();
        _blink.reset();
      }
    }
  }

  void _scheduleBlink() {
    _blinkTimer?.cancel();
    final r = Random(widget.pet.seed.value ^ 0xBADC0DE);
    final ms = 1100 + r.nextInt(2400);
    _blinkTimer = Timer(Duration(milliseconds: ms), () async {
      if (!mounted) return;
      await _blink.forward(from: 0.0);
      await _blink.reverse(from: 1.0);
      _scheduleBlink();
    });
  }

  @override
  void dispose() {
    _blinkTimer?.cancel();
    _idle.dispose();
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // RepaintBoundary outside AnimatedBuilder to prevent widget rebuilds
    // Only the painter delegate changes, not the widget tree
    return RepaintBoundary(
      child: SizedBox(
        width: 280,
        height: 280,
        child: AnimatedBuilder(
          animation: widget.animationsEnabled
              ? Listenable.merge([_idle, _blink])
              : const AlwaysStoppedAnimation(0),
          builder: (_, __) {
            final t = widget.animationsEnabled ? _idle.value : 0.0;
            final bob = sin(t * pi);
            final breath = (sin(t * 2 * pi) + 1) * 0.5;
            final blink = widget.animationsEnabled ? _blink.value : 0.0;

            final input = PetRenderInput(
              dna: widget.pet.dna,
              states: widget.pet.states,
              cosmetics: widget.pet.cosmetics,
              anim: PetAnimParams(idleT: t, bob: bob, breath: breath, blink: blink),
              config: widget.config,
            );

            return CustomPaint(
              painter: _PetPainter(renderer: _renderer, input: input, seed: widget.pet.seed.value),
            );
          },
        ),
      ),
    );
  }
}

class _PetPainter extends CustomPainter {
  final PetRenderer renderer;
  final PetRenderInput input;
  final int seed;

  _PetPainter({required this.renderer, required this.input, required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    renderer.paint(canvas: canvas, size: size, input: input);
  }

  @override
  bool shouldRepaint(covariant _PetPainter oldDelegate) {
    // Optimize: check anim first (changes every frame), then static data
    if (oldDelegate.input.anim != input.anim) return true;
    if (oldDelegate.seed != seed) return true;
    if (oldDelegate.input.dna != input.dna) return true;
    if (oldDelegate.input.states != input.states) return true;
    if (oldDelegate.input.cosmetics != input.cosmetics) return true;
    return false;
  }
}
