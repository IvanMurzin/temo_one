import "package:flutter/material.dart";
import "package:temo_one/presentation/rooms/room_background_contract.dart";
import "package:temo_one/presentation/store/store_screen.dart";
import "package:temo_one/presentation/ui/widgets/wallet_chip.dart";

/// Game-like top bar showing room name/icon and wallet.
/// Positioned in RoomShellPage Stack with SafeArea top.
class GameTopBar extends StatelessWidget {
  const GameTopBar({super.key, required this.currentRoomIndex});

  final int currentRoomIndex;

  RoomId get _roomId => roomIdFromIndex(currentRoomIndex);

  String _getRoomName(RoomId roomId) {
    switch (roomId) {
      case RoomId.main:
        return "Main";
      case RoomId.bathroom:
        return "Bathroom";
      case RoomId.kitchen:
        return "Kitchen";
      case RoomId.play:
        return "Play";
    }
  }

  IconData _getRoomIcon(RoomId roomId) {
    switch (roomId) {
      case RoomId.main:
        return Icons.home_rounded;
      case RoomId.bathroom:
        return Icons.bathtub_rounded;
      case RoomId.kitchen:
        return Icons.kitchen_rounded;
      case RoomId.play:
        return Icons.toys_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(18.0)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Room name/icon (left) + Shop button (if main room)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(_getRoomIcon(_roomId), size: 20.0, color: colorScheme.primary),
                  const SizedBox(width: 8.0),
                  Text(
                    _getRoomName(_roomId),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  if (_roomId == RoomId.main) ...[
                    const SizedBox(width: 16.0),
                    IconButton(
                      icon: const Icon(Icons.shopping_bag_rounded),
                      iconSize: 20.0,
                      color: colorScheme.primary,
                      onPressed: () {
                        Navigator.of(
                          context,
                          rootNavigator: true,
                        ).push(MaterialPageRoute(builder: (_) => const StoreScreen()));
                      },
                      tooltip: "Shop",
                    ),
                  ],
                ],
              ),
              // Wallet chip (right) - icon+text icon+text
              const WalletChip(),
            ],
          ),
        ),
      ),
    );
  }
}
