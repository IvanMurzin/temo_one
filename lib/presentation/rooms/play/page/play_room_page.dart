import "package:flutter/material.dart";
import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/presentation/rooms/widgets/room_action_cta.dart";

class PlayRoomPage extends StatelessWidget {
  const PlayRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Playroom")),
      body: const Stack(
        children: [
          // Room background/content can go here
          Center(child: Text("Playroom")),
          // Action CTA at bottom (positioned by RoomActionCta itself)
          RoomActionCta(
            type: CareActionType.play,
            label: "Play",
            icon: Icons.toys_rounded,
            subtitle: "+Fun",
          ),
        ],
      ),
    );
  }
}
