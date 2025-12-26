import "package:flutter/material.dart";
import "package:temo_one/presentation/pet/page/pet_page.dart";
import "package:temo_one/presentation/rooms/room_background_contract.dart";
import "package:temo_one/presentation/rooms/widgets/room_scaffold.dart";

class MainRoomPage extends StatelessWidget {
  const MainRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return RoomScaffold(
      roomId: RoomId.main,
      child: const PetPage(),
    );
  }
}
