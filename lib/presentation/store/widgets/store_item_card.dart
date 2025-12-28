import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/core/di/injection.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/pet/rendering/accessories/accessory_registry.dart";
import "package:temo_one/presentation/store/widgets/accessory_preview.dart";

/// Item card for store with preview image, price, status, and CTA button.
class StoreItemCard extends StatelessWidget {
  const StoreItemCard({required this.item, super.key});

  final ShopItem item;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<GameCubit, GameCubitState, _ItemState?>(
      selector: (state) {
        return state.maybeMap(
          ready: (state) {
            final gameState = state.gameState;
            final walletSoft = gameState.wallet.softCurrency;
            final owned = (gameState.inventory.items[item.id] ?? 0) > 0;
            final isEquipped = _isItemEquipped(item, gameState.pet.cosmetics);
            final canAfford = walletSoft >= item.priceSoft;
            return _ItemState(
              walletSoft: walletSoft,
              owned: owned,
              isEquipped: isEquipped,
              canAfford: canAfford,
            );
          },
          orElse: () => null,
        );
      },
      builder: (context, itemState) {
        if (itemState == null) {
          return const SizedBox.shrink();
        }

        final registry = getIt<AccessoryRegistry>();
        final registryFound = registry.byId(item.accessoryKey) != null;

        return _StoreItemCardContent(
          item: item,
          walletSoft: itemState.walletSoft,
          owned: itemState.owned,
          isEquipped: itemState.isEquipped,
          canAfford: itemState.canAfford,
          registryFound: registryFound,
        );
      },
    );
  }

  bool _isItemEquipped(ShopItem item, EquippedCosmetics cosmetics) {
    final equippedAccessory = switch (item.slot) {
      "head" => cosmetics.head?.value,
      "face" => cosmetics.face?.value,
      "back" => cosmetics.back?.value,
      "paws" => cosmetics.paws?.value,
      "hand" => cosmetics.hand?.value,
      _ => null,
    };
    return equippedAccessory == item.accessoryKey;
  }
}

class _ItemState {
  final int walletSoft;
  final bool owned;
  final bool isEquipped;
  final bool canAfford;

  _ItemState({
    required this.walletSoft,
    required this.owned,
    required this.isEquipped,
    required this.canAfford,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _ItemState &&
          runtimeType == other.runtimeType &&
          walletSoft == other.walletSoft &&
          owned == other.owned &&
          isEquipped == other.isEquipped &&
          canAfford == other.canAfford;

  @override
  int get hashCode =>
      walletSoft.hashCode ^ owned.hashCode ^ isEquipped.hashCode ^ canAfford.hashCode;
}

class _StoreItemCardContent extends StatelessWidget {
  const _StoreItemCardContent({
    required this.item,
    required this.walletSoft,
    required this.owned,
    required this.isEquipped,
    required this.canAfford,
    required this.registryFound,
  });

  final ShopItem item;
  final int walletSoft;
  final bool owned;
  final bool isEquipped;
  final bool canAfford;
  final bool registryFound;

  static const double _previewSize = 64.0;
  static const double _spacingSmall = 12.0;
  static const double _spacingMedium = 16.0;
  static const double _buttonWidth = 120.0;
  static const double _cardBorderRadius = 20.0;
  static const double _badgeBorderRadius = 8.0;
  static const double _iconSize = 20.0;
  static const double _surfaceAlpha = 0.5;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final cubit = context.read<GameCubit>();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: _spacingMedium, vertical: 8.0),
      padding: const EdgeInsets.all(_spacingMedium),
      decoration: BoxDecoration(
        color: colorScheme.surface.withValues(alpha: _surfaceAlpha),
        borderRadius: BorderRadius.circular(_cardBorderRadius),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: AccessoryPreview(accessoryId: item.accessoryKey, size: _previewSize),
          ),
          const SizedBox(width: _spacingSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTitle(theme, colorScheme),
                const SizedBox(height: _spacingSmall),
                _buildPrice(theme, colorScheme),
                const SizedBox(height: _spacingSmall),
                if (!registryFound) _buildSoonBadge(theme, colorScheme),
                if (registryFound && (owned || isEquipped)) _buildStatusBadge(theme, colorScheme),
              ],
            ),
          ),
          const SizedBox(width: _spacingMedium),
          SizedBox(
            width: _buttonWidth,
            child: _buildActionButton(context, cubit, colorScheme, theme),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle(ThemeData theme, ColorScheme colorScheme) {
    return Text(
      item.title,
      style: theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildPrice(ThemeData theme, ColorScheme colorScheme) {
    return Row(
      children: [
        Icon(
          Icons.monetization_on_rounded,
          size: _iconSize,
          color: canAfford ? colorScheme.primary : colorScheme.error,
        ),
        const SizedBox(width: 6.0),
        Text(
          "${item.priceSoft}",
          style: theme.textTheme.titleMedium?.copyWith(
            color: canAfford ? colorScheme.onSurface : colorScheme.error,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildSoonBadge(ThemeData theme, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: _spacingSmall, vertical: 6.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(_badgeBorderRadius),
      ),
      child: Text(
        "Soon",
        style: theme.textTheme.labelMedium?.copyWith(
          color: colorScheme.onSurface.withValues(alpha: 0.7),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildStatusBadge(ThemeData theme, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: _spacingSmall, vertical: 6.0),
      decoration: BoxDecoration(
        color: isEquipped ? colorScheme.secondaryContainer : colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(_badgeBorderRadius),
      ),
      child: Text(
        isEquipped ? "Equipped" : "Owned",
        style: theme.textTheme.labelMedium?.copyWith(
          color: isEquipped ? colorScheme.onSecondaryContainer : colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    GameCubit cubit,
    ColorScheme colorScheme,
    ThemeData theme,
  ) {
    if (!registryFound) {
      return _buildDisabledButton(colorScheme, theme);
    }

    final isMutating = cubit.isMutating;

    if (isEquipped) {
      return _buildUnequipButton(context, cubit, colorScheme, isMutating);
    } else if (owned) {
      return _buildEquipButton(context, cubit, colorScheme, isMutating);
    } else {
      return _buildBuyButton(context, cubit, colorScheme, isMutating);
    }
  }

  Widget _buildDisabledButton(ColorScheme colorScheme, ThemeData theme) {
    return ElevatedButton(
      onPressed: null,
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.surfaceContainerHighest,
        foregroundColor: colorScheme.onSurface.withValues(alpha: 0.38),
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      ),
      child: const Text("Buy"),
    );
  }

  Widget _buildUnequipButton(
    BuildContext context,
    GameCubit cubit,
    ColorScheme colorScheme,
    bool isMutating,
  ) {
    return ElevatedButton(
      onPressed: isMutating ? null : () => _handleUnequip(context, cubit, colorScheme),
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.secondary,
        foregroundColor: colorScheme.onSecondary,
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      ),
      child: const Text("Unequip"),
    );
  }

  Widget _buildEquipButton(
    BuildContext context,
    GameCubit cubit,
    ColorScheme colorScheme,
    bool isMutating,
  ) {
    return ElevatedButton(
      onPressed: isMutating ? null : () => _handleEquip(context, cubit, colorScheme),
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      ),
      child: const Text("Equip"),
    );
  }

  Widget _buildBuyButton(
    BuildContext context,
    GameCubit cubit,
    ColorScheme colorScheme,
    bool isMutating,
  ) {
    return ElevatedButton(
      onPressed: (canAfford && !isMutating) ? () => _handleBuy(context, cubit, colorScheme) : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: canAfford ? colorScheme.primary : colorScheme.surfaceContainerHighest,
        foregroundColor: canAfford
            ? colorScheme.onPrimary
            : colorScheme.onSurface.withValues(alpha: 0.38),
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      ),
      child: const Text("Buy"),
    );
  }

  Future<void> _handleUnequip(
    BuildContext context,
    GameCubit cubit,
    ColorScheme colorScheme,
  ) async {
    final success = await cubit.unequipShopItem(item.id);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? "Unequipped" : "Failed to unequip"),
          backgroundColor: success ? colorScheme.primaryContainer : colorScheme.errorContainer,
        ),
      );
    }
  }

  Future<void> _handleEquip(BuildContext context, GameCubit cubit, ColorScheme colorScheme) async {
    final success = await cubit.equipShopItem(item.id);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? "Equipped: ${item.title}" : "Failed to equip"),
          backgroundColor: success ? colorScheme.primaryContainer : colorScheme.errorContainer,
        ),
      );
    }
  }

  Future<void> _handleBuy(BuildContext context, GameCubit cubit, ColorScheme colorScheme) async {
    final success = await cubit.buyShopItem(item.id);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? "Purchased: ${item.title}" : "Not enough coins"),
          backgroundColor: success ? colorScheme.primaryContainer : colorScheme.errorContainer,
        ),
      );
    }
  }
}
