import "package:temo_one/domain/game/entity/game_config.dart";

/// Accessory slot type for catalog grouping.
enum AccessorySlot {
  head,
  face,
  back,
  paws,
  hand,
  other,
}

/// View model for store catalog with items grouped by slot.
///
/// Provides stable ordering and grouping of shop items by their accessory slot.
/// Items within each slot are sorted by price (ascending) then by title (ascending).
class StoreCatalogVm {
  /// Items grouped by slot.
  final Map<AccessorySlot, List<ShopItem>> groupedItems;

  /// Slot order for display (stable order for UI).
  static const List<AccessorySlot> slotOrder = [
    AccessorySlot.head,
    AccessorySlot.face,
    AccessorySlot.back,
    AccessorySlot.paws,
    AccessorySlot.hand,
    AccessorySlot.other,
  ];

  StoreCatalogVm(this.groupedItems);

  /// Builds catalog from shop items.
  ///
  /// Groups items by slot and sorts them by price (ascending) then by title (ascending).
  factory StoreCatalogVm.fromItems(List<ShopItem> items) {
    final grouped = <AccessorySlot, List<ShopItem>>{};

    for (final item in items) {
      final slot = _parseSlot(item.slot);
      grouped.putIfAbsent(slot, () => []).add(item);
    }

    // Sort items within each slot: by priceSoft then by title
    for (final slot in grouped.keys) {
      final slotItems = grouped[slot]!;
      slotItems.sort((a, b) {
        final priceCompare = a.priceSoft.compareTo(b.priceSoft);
        if (priceCompare != 0) return priceCompare;
        return a.title.compareTo(b.title);
      });
    }

    return StoreCatalogVm(grouped);
  }

  /// Parses slot string to AccessorySlot enum.
  ///
  /// Returns [AccessorySlot.other] for unknown slot values.
  static AccessorySlot _parseSlot(String slot) {
    return switch (slot.toLowerCase()) {
      "head" => AccessorySlot.head,
      "face" => AccessorySlot.face,
      "back" => AccessorySlot.back,
      "paws" => AccessorySlot.paws,
      "hand" => AccessorySlot.hand,
      _ => AccessorySlot.other,
    };
  }

  /// Gets display title for slot.
  static String slotTitle(AccessorySlot slot) {
    return switch (slot) {
      AccessorySlot.head => "Head",
      AccessorySlot.face => "Glasses",
      AccessorySlot.back => "Back",
      AccessorySlot.paws => "Paws",
      AccessorySlot.hand => "Hand",
      AccessorySlot.other => "Other",
    };
  }

  /// Gets items for a slot (empty list if slot not present).
  List<ShopItem> itemsForSlot(AccessorySlot slot) {
    return groupedItems[slot] ?? [];
  }

  /// Gets all slots that have items, in display order.
  List<AccessorySlot> get slotsWithItems {
    return slotOrder.where((slot) => groupedItems.containsKey(slot)).toList();
  }
}

