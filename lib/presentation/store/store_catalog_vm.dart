import "package:temo_one/domain/game/entity/game_config.dart";

/// Accessory slot type for catalog grouping.
/// Maps directly to domain AccessorySlot enum (all 5 slots covered).
enum AccessorySlotUi { back, head, face, neck, hand }

/// View model for store catalog with items grouped by slot.
///
/// Provides stable ordering and grouping of shop items by their accessory slot.
/// Items within each slot are sorted by price (ascending) then by title (ascending).
class StoreCatalogVm {
  /// Items grouped by slot.
  final Map<AccessorySlotUi, List<ShopItem>> groupedItems;

  /// Slot order for display (stable order for UI).
  static const List<AccessorySlotUi> slotOrder = [
    AccessorySlotUi.back,
    AccessorySlotUi.head,
    AccessorySlotUi.face,
    AccessorySlotUi.neck,
    AccessorySlotUi.hand,
  ];

  StoreCatalogVm(this.groupedItems);

  /// Builds catalog from shop items.
  ///
  /// Groups items by slot and sorts them by price (ascending) then by title (ascending).
  factory StoreCatalogVm.fromItems(List<ShopItem> items) {
    final grouped = <AccessorySlotUi, List<ShopItem>>{};

    for (final item in items) {
      final slot = _mapSlot(item.slot);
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

  /// Maps domain AccessorySlot to UI AccessorySlotUi enum.
  static AccessorySlotUi _mapSlot(AccessorySlot slot) {
    return switch (slot) {
      AccessorySlot.back => AccessorySlotUi.back,
      AccessorySlot.head => AccessorySlotUi.head,
      AccessorySlot.face => AccessorySlotUi.face,
      AccessorySlot.neck => AccessorySlotUi.neck,
      AccessorySlot.hand => AccessorySlotUi.hand,
    };
  }

  /// Gets display title for slot.
  static String slotTitle(AccessorySlotUi slot) {
    return switch (slot) {
      AccessorySlotUi.back => "Back",
      AccessorySlotUi.head => "Head",
      AccessorySlotUi.face => "Glasses",
      AccessorySlotUi.neck => "Neck",
      AccessorySlotUi.hand => "Hand",
    };
  }

  /// Gets items for a slot (empty list if slot not present).
  List<ShopItem> itemsForSlot(AccessorySlotUi slot) {
    return groupedItems[slot] ?? [];
  }

  /// Gets all slots that have items, in display order.
  List<AccessorySlotUi> get slotsWithItems {
    return slotOrder.where((slot) => groupedItems.containsKey(slot)).toList();
  }
}
