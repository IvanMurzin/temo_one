import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";

/// Store screen showing shop items with buy/equip functionality.
class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shop"),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocBuilder<GameCubit, GameCubitState>(
        builder: (context, state) {
          return state.maybeMap(
            ready: (state) {
              final gameState = state.gameState;
              final shopItems = gameState.configSnapshot.shop.items;
              final wallet = gameState.wallet;
              final inventory = gameState.inventory;
              final equippedCosmetics = gameState.pet.cosmetics;

              if (shopItems.isEmpty) {
                return const Center(child: Text("No items available"));
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: shopItems.length,
                itemBuilder: (context, index) {
                  final item = shopItems[index];
                  final owned = (inventory.items[item.id] ?? 0) > 0;
                  final isEquipped = _isItemEquipped(item, equippedCosmetics);
                  final canAfford = wallet.softCurrency >= item.priceSoft;

                  return _ShopItemCard(
                    item: item,
                    owned: owned,
                    isEquipped: isEquipped,
                    canAfford: canAfford,
                    wallet: wallet.softCurrency,
                  );
                },
              );
            },
            orElse: () => const Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }

  bool _isItemEquipped(ShopItem item, EquippedCosmetics cosmetics) {
    final slot = switch (item.slot) {
      "head" => cosmetics.head,
      "face" => cosmetics.face,
      "back" => cosmetics.back,
      "paws" => cosmetics.paws,
      "hand" => cosmetics.hand,
      _ => null,
    };
    return slot?.value == item.accessoryKey;
  }
}

class _ShopItemCard extends StatelessWidget {
  const _ShopItemCard({
    required this.item,
    required this.owned,
    required this.isEquipped,
    required this.canAfford,
    required this.wallet,
  });

  final ShopItem item;
  final bool owned;
  final bool isEquipped;
  final bool canAfford;
  final int wallet;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GameCubit>();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Item icon placeholder
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getSlotIcon(item.slot),
                size: 32,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(width: 16.0),
            // Item info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Row(
                    children: [
                      Icon(Icons.monetization_on_rounded, size: 16, color: colorScheme.primary),
                      const SizedBox(width: 4.0),
                      Text(
                        "${item.priceSoft}",
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: canAfford ? colorScheme.onSurface : colorScheme.error,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Action button
            _buildActionButton(context, cubit, colorScheme),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, GameCubit cubit, ColorScheme colorScheme) {
    if (isEquipped) {
      return OutlinedButton(
        onPressed: null,
        child: const Text("Equipped"),
      );
    } else if (owned) {
      return ElevatedButton(
        onPressed: cubit.isMutating
            ? null
            : () async {
                final success = await cubit.equipShopItem(item.id);
                if (context.mounted) {
                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${item.title} equipped!")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Failed to equip item")),
                    );
                  }
                }
              },
        child: const Text("Equip"),
      );
    } else {
      return ElevatedButton(
        onPressed: (canAfford && !cubit.isMutating)
            ? () async {
                final success = await cubit.buyShopItem(item.id);
                if (context.mounted) {
                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${item.title} purchased!")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Not enough coins")),
                    );
                  }
                }
              }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: canAfford ? colorScheme.primary : colorScheme.surfaceContainerHighest,
          foregroundColor: canAfford ? colorScheme.onPrimary : colorScheme.onSurface.withValues(alpha: 0.38),
        ),
        child: const Text("Buy"),
      );
    }
  }

  IconData _getSlotIcon(String slot) {
    return switch (slot) {
      "head" => Icons.celebration_rounded,
      "face" => Icons.visibility_rounded,
      "back" => Icons.style_rounded,
      "paws" => Icons.pets_rounded,
      "hand" => Icons.diamond_rounded,
      _ => Icons.shopping_bag_rounded,
    };
  }
}

