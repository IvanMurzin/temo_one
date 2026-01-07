import "package:flutter/material.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/presentation/store/store_catalog_vm.dart";
import "package:temo_one/presentation/store/widgets/store_item_card.dart";

/// Section widget for a slot category with header and vertical item list.
class StoreSection extends StatelessWidget {
  const StoreSection({
    required this.slot,
    required this.items,
    super.key,
  });

  final AccessorySlotUi slot;
  final List<ShopItem> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Text(
            StoreCatalogVm.slotTitle(slot),
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
        ),
        // Vertical list of items
        ...items.map((item) => StoreItemCard(
              item: item,
            )),
        const SizedBox(height: 8.0),
      ],
    );
  }
}
