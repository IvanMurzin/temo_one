import "package:flutter/material.dart";
import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/presentation/rooms/room_background_contract.dart";
import "package:temo_one/presentation/rooms/widgets/room_action_cta.dart";
import "package:temo_one/presentation/rooms/widgets/room_scaffold.dart";

class PlayRoomPage extends StatelessWidget {
  const PlayRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return RoomScaffold(
      roomId: RoomId.play,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            // Minigame launch CTA (consistent with other rooms)
            RoomActionCta(
              type: CareActionType.play,
              label: "Play Mini-game",
              icon: Icons.toys_rounded,
              subtitle: "+Fun",
            ),
          ],
        ),
      ),
    );
  }
}
