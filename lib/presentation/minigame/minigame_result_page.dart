import "package:flutter/material.dart";
import "package:temo_one/domain/minigame/entity/mini_game_outcome.dart";

/// Debug screen showing minigame outcome results.
class MiniGameResultPage extends StatelessWidget {
  const MiniGameResultPage({super.key, required this.outcome});

  final MiniGameOutcome outcome;

  static const double _padding = 16.0;
  static const double _spacing = 24.0;
  static const double _titleFontSize = 24.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mini-game results"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(_padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Mini-game results",
              style: TextStyle(
                fontSize: _titleFontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: _spacing),
            _ResultRow(label: "Score", value: "${outcome.score}"),
            _ResultRow(
              label: "Completed",
              value: outcome.completed ? "Yes" : "No",
            ),
            _ResultRow(
              label: "Duration",
              value: "${outcome.duration.inSeconds}s",
            ),
            _ResultRow(label: "Collected", value: "${outcome.collected}"),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text("Back to Play"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.label, required this.value});

  final String label;
  final String value;

  static const double _bottomPadding = 16.0;
  static const double _fontSize = 16.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: _bottomPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$label:",
            style: const TextStyle(
              fontSize: _fontSize,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: _fontSize),
          ),
        ],
      ),
    );
  }
}


