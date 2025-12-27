import "dart:async";

import "package:flame/game.dart";
import "package:flutter/material.dart";
import "package:temo_one/domain/minigame/entity/mini_game_outcome.dart";
import "package:temo_one/presentation/minigame/flame/constants/minigame_constants.dart";
import "package:temo_one/presentation/minigame/flame/tap_collect_game.dart";

/// Page that hosts a Flame minigame and returns MiniGameOutcome via Navigator.pop.
class MiniGamePage extends StatefulWidget {
  const MiniGamePage({super.key});

  @override
  State<MiniGamePage> createState() => _MiniGamePageState();
}

class _MiniGamePageState extends State<MiniGamePage> with WidgetsBindingObserver {
  late final TapCollectGame _game;
  bool _returned = false;
  Timer? _hudUpdateTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _game = TapCollectGame(onFinished: _handleFinished);
    _startHudUpdateTimer();
  }

  void _startHudUpdateTimer() {
    _hudUpdateTimer = Timer.periodic(MinigameConstants.hudUpdateInterval, (_) {
      if (!mounted || _returned) return;
      setState(() {});
    });
  }

  @override
  void dispose() {
    _hudUpdateTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _game.onRemove();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        _game.pauseEngine();
        break;
      case AppLifecycleState.resumed:
        if (!_returned && !_game.isFinished) {
          _game.resumeEngine();
        }
        break;
      case AppLifecycleState.hidden:
        break;
    }
  }

  void _handleFinished(MiniGameOutcome outcome) {
    if (_returned) return;
    _returned = true;
    if (mounted) {
      Navigator.of(context).pop(outcome);
    }
  }

  void _handleEarlyExit() {
    if (_returned) return;
    _returned = true;

    _game.pauseEngine();

    if (mounted) {
      Navigator.of(context).pop(_createEarlyExitOutcome());
    }
  }

  MiniGameOutcome _createEarlyExitOutcome() {
    return MiniGameOutcome(
      score: _game.score,
      duration: _game.elapsed,
      completed: false,
      collected: _game.collected,
    );
  }

  void _onPopInvokedWithResult(bool didPop, dynamic result) {
    if (didPop || _returned) return;
    _handleEarlyExit();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: _onPopInvokedWithResult,
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              // Game widget
              GameWidget<TapCollectGame>.controlled(
                gameFactory: () => _game,
                overlayBuilderMap: {
                  "hud": (context, game) => _HudOverlay(game: game, onExit: _handleEarlyExit),
                },
                initialActiveOverlays: const ["hud"],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HudOverlay extends StatelessWidget {
  const _HudOverlay({required this.game, required this.onExit});

  final TapCollectGame game;
  final VoidCallback onExit;

  static const double _padding = 16.0;
  static const double _containerPadding = 8.0;
  static const double _iconSize = 20.0;
  static const double _fontSize = 16.0;
  static const double _borderRadius = 8.0;
  static const double _backgroundAlpha = 0.7;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: _padding,
      left: _padding,
      right: _padding,
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [_buildScoreTimeContainer(), _buildExitButton()],
        ),
      ),
    );
  }

  Widget _buildScoreTimeContainer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: _padding, vertical: _containerPadding),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: _backgroundAlpha),
        borderRadius: BorderRadius.circular(_borderRadius),
      ),
      child: Row(
        children: [
          const Icon(Icons.star, color: Colors.amber, size: _iconSize),
          const SizedBox(width: _containerPadding),
          Text("Score: ${game.score}", style: _textStyle),
          const SizedBox(width: _padding),
          const Icon(Icons.timer, color: Colors.blue, size: _iconSize),
          const SizedBox(width: _containerPadding),
          Text("Time: ${game.timeLeft.inSeconds}s", style: _textStyle),
        ],
      ),
    );
  }

  Widget _buildExitButton() {
    return Material(
      color: Colors.red.withValues(alpha: _backgroundAlpha),
      borderRadius: BorderRadius.circular(_borderRadius),
      child: InkWell(
        onTap: onExit,
        borderRadius: BorderRadius.circular(_borderRadius),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: _padding, vertical: _containerPadding),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.exit_to_app, color: Colors.white, size: _iconSize),
              SizedBox(width: _containerPadding),
              Text("Exit", style: _textStyle),
            ],
          ),
        ),
      ),
    );
  }

  static const TextStyle _textStyle = TextStyle(
    color: Colors.white,
    fontSize: _fontSize,
    fontWeight: FontWeight.bold,
  );
}
