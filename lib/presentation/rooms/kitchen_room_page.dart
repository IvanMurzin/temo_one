import "package:flutter/material.dart";

class KitchenRoomPage extends StatelessWidget {
  const KitchenRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kitchen")),
      body: const Center(child: Text("Kitchen - Coming soon")),
    );
  }
}

