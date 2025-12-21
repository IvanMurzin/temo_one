import "package:flutter/material.dart";

class PlayRoomPage extends StatelessWidget {
  const PlayRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Playroom")),
      body: const Center(child: Text("Playroom - Coming soon")),
    );
  }
}

