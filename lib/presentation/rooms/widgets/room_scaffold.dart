import "package:flutter/material.dart";

import "../room_background_contract.dart";
import "room_background.dart";

class RoomScaffold extends StatelessWidget {
  final RoomId roomId;
  final Widget child;
  const RoomScaffold({required this.roomId, required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        RoomBackground(roomId: roomId),
        child,
      ],
    );
  }
}
