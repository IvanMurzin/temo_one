import "package:flutter/material.dart";
import "package:temo_one/core/utils/logger.dart";
import "package:temo_one/domain/minigame/entity/mini_game_outcome.dart";
import "package:temo_one/presentation/minigame/mini_game_page.dart";
import "package:temo_one/presentation/minigame/minigame_result_page.dart";
import "package:temo_one/presentation/rooms/room_background_contract.dart";
import "package:temo_one/presentation/rooms/widgets/room_scaffold.dart";

class PlayRoomPage extends StatelessWidget {
  const PlayRoomPage({super.key});

  Future<void> _launchMinigame(BuildContext context) async {
    // Navigate to minigame using rootNavigator (above shell)
    final outcome = await Navigator.of(
      context,
      rootNavigator: true,
    ).push<MiniGameOutcome>(MaterialPageRoute(builder: (_) => const MiniGamePage()));

    // Guard: return if outcome is null (should not happen, but safety first)
    if (outcome == null) {
      logger.d("PlayRoomPage: minigame outcome is null, returning");
      return;
    }

    // Log outcome for debugging
    logger.d(
      "PlayRoomPage: minigame completed\n"
      "  score: ${outcome.score}\n"
      "  completed: ${outcome.completed}\n"
      "  duration: ${outcome.duration.inSeconds}s\n"
      "  collected: ${outcome.collected}",
    );

    // Navigate to result screen (check context is still mounted)
    if (!context.mounted) return;
    await Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute(builder: (_) => MiniGameResultPage(outcome: outcome)));
  }

  @override
  Widget build(BuildContext context) {
    return RoomScaffold(
      roomId: RoomId.play,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text("Playroom")),
        body: Stack(
          children: [
            // Minigame launch button (single entry point)
            Positioned(
              bottom: 24,
              left: 16,
              right: 16,
              child: ElevatedButton.icon(
                onPressed: () => _launchMinigame(context),
                icon: const Icon(Icons.toys_rounded),
                label: const Text("Play Mini-game"),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
