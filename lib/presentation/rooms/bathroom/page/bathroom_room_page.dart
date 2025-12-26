import "package:flutter/material.dart";
import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/presentation/rooms/room_background_contract.dart";
import "package:temo_one/presentation/rooms/widgets/room_action_cta.dart";
import "package:temo_one/presentation/rooms/widgets/room_scaffold.dart";

class BathroomRoomPage extends StatelessWidget {
  const BathroomRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return RoomScaffold(
      roomId: RoomId.bathroom,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text("Bathroom")),
        body: const Stack(
          children: [
            // Action CTA at bottom (positioned by RoomActionCta itself)
            RoomActionCta(
              type: CareActionType.clean,
              label: "Clean",
              icon: Icons.cleaning_services_rounded,
              subtitle: "-Dirt",
            ),
          ],
        ),
      ),
    );
  }
}
