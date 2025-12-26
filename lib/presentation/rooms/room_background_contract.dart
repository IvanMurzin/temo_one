import "package:flutter/material.dart";

enum RoomId {
  main,
  bathroom,
  kitchen,
  play,
}

const Map<RoomId, String> roomBackgroundPath = {
  RoomId.main: "assets/rooms/main/room_main.png",
  RoomId.bathroom: "assets/rooms/bathroom/room_bathroom.png",
  RoomId.kitchen: "assets/rooms/kitchen/room_kitchen.png",
  RoomId.play: "assets/rooms/play/room_play.png",
};

RoomId roomIdFromIndex(int index) {
  switch (index) {
    case 0:
      return RoomId.main;
    case 1:
      return RoomId.bathroom;
    case 2:
      return RoomId.kitchen;
    case 3:
      return RoomId.play;
    default:
      return RoomId.main;
  }
}

Future<void> precacheAllRoomBackgrounds(BuildContext context) async {
  for (final path in roomBackgroundPath.values) {
    await precacheImage(AssetImage(path), context);
  }
}

