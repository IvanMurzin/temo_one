import "package:flutter/material.dart";

import "../room_background_contract.dart";

class RoomBackground extends StatelessWidget {
  final RoomId roomId;
  const RoomBackground({required this.roomId, super.key});

  @override
  Widget build(BuildContext context) {
    final path = roomBackgroundPath[roomId]!;
    return RepaintBoundary(
      child: Image.asset(path, fit: BoxFit.cover, filterQuality: FilterQuality.low),
    );
  }
}
