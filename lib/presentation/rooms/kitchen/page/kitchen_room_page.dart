import "package:flutter/material.dart";
import "package:temo_one/domain/game/entity/care_action.dart";
import "package:temo_one/presentation/rooms/room_background_contract.dart";
import "package:temo_one/presentation/rooms/widgets/room_action_cta.dart";
import "package:temo_one/presentation/rooms/widgets/room_scaffold.dart";

class KitchenRoomPage extends StatelessWidget {
  const KitchenRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return RoomScaffold(
      roomId: RoomId.kitchen,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text("Kitchen")),
        body: const Stack(
          children: [
            // Action CTA at bottom (positioned by RoomActionCta itself)
            RoomActionCta(
              type: CareActionType.feed,
              label: "Feed",
              icon: Icons.restaurant_rounded,
              subtitle: "+Satiety",
            ),
          ],
        ),
      ),
    );
  }
}
