import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/core/di/injection.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";
import "package:temo_one/presentation/pet/rendering/accessories/accessory_registry.dart";
import "package:temo_one/presentation/store/store_catalog_vm.dart";
import "package:temo_one/presentation/store/widgets/store_section.dart";
import "package:temo_one/presentation/ui/widgets/wallet_chip.dart";

/// Store screen with immersive background and sectioned item layout.
class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  bool _didPrecache = false;

  static const String _backgroundAsset = "assets/store/store_background.png";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_didPrecache && mounted) {
        _didPrecache = true;
        _precacheImages();
      }
    });
  }

  Future<void> _precacheImages() async {
    if (!mounted) return;
    await precacheImage(const AssetImage(_backgroundAsset), context);
  }

  List<ShopItem> _filterAvailableItems(List<ShopItem> shopItems) {
    final registry = getIt<AccessoryRegistry>();
    return shopItems.where((item) {
      final accessory = registry.byId(item.accessoryKey);
      return accessory != null;
    }).toList();
  }

  Widget _buildEmptyState(ThemeData theme, ColorScheme colorScheme) {
    return Center(
      child: Text(
        "No items available",
        style: theme.textTheme.titleMedium?.copyWith(color: colorScheme.onSurface),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background: store background image with darkening overlay
          RepaintBoundary(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: Image.asset(
                    _StoreScreenState._backgroundAsset,
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.low,
                  ),
                ),
                Container(color: Colors.black.withValues(alpha: 0.25)),
              ],
            ),
          ),
          // Store chrome
          SafeArea(
            child: Column(
              children: [
                // Top bar: back button + title + wallet
                _StoreTopBar(colorScheme: colorScheme, theme: theme),
                // Content: sections
                Expanded(
                  child: BlocBuilder<GameCubit, GameCubitState>(
                    builder: (context, state) {
                      return state.maybeMap(
                        ready: (state) {
                          final shopItems = state.gameState.configSnapshot.shop.items;
                          final availableItems = _filterAvailableItems(shopItems);

                          if (availableItems.isEmpty) {
                            return _buildEmptyState(theme, colorScheme);
                          }

                          final catalog = StoreCatalogVm.fromItems(availableItems);
                          final slots = catalog.slotsWithItems;

                          return ListView.builder(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            itemCount: slots.length,
                            itemBuilder: (context, index) {
                              final slot = slots[index];
                              final items = catalog.itemsForSlot(slot);
                              return StoreSection(slot: slot, items: items);
                            },
                          );
                        },
                        orElse: () => const Center(child: CircularProgressIndicator()),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StoreTopBar extends StatelessWidget {
  const _StoreTopBar({required this.colorScheme, required this.theme});

  final ColorScheme colorScheme;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16.0),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            colorScheme.surface.withValues(alpha: 0.4),
            colorScheme.surface.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(18.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Back button + title
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                color: colorScheme.onSurface,
                onPressed: () => Navigator.of(context).pop(),
                tooltip: "Back",
              ),
              const SizedBox(width: 8.0),
              Text(
                "Shop",
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
          // Wallet chip
          const WalletChip(),
        ],
      ),
    );
  }
}
