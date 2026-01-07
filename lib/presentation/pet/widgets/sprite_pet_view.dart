import "package:flutter/foundation.dart";
import "package:flutter/material.dart";

import "../../../domain/game/entity/game_config.dart";
import "../../../domain/pet/entity/pet.dart";
import "../sprite/pet_palettes.dart";
import "../sprite/slot_guide_overlay.dart";
import "../sprite/sprite_pet_assets.dart";
import "../sprite/sprite_pet_stack_config.dart";

/// Renders pet as a stack of sprite images (PNG parts) using PetDna (morphology/face/appearance).
/// Z-order (canon v1): accBack → tail → body → ears → eyes → mouth → accFace → accHead → accNeck → accHand
/// All transforms come from SpritePetStackConfig.
/// Renders equipped accessories as overlays based on shop config (no hardcoded lists).
class SpritePetView extends StatelessWidget {
  final Pet pet;
  final double size;
  final SpritePetStackConfig config;
  final List<ShopItem> shopItems;

  const SpritePetView({
    super.key,
    required this.pet,
    this.size = 280,
    this.config = const SpritePetStackConfig(),
    this.shopItems = const [],
  });

  @override
  Widget build(BuildContext context) {
    final dna = pet.dna;
    final appearance = dna.appearance;
    final paletteColor = getPaletteColor(appearance.paletteId);

    final assets = _PetAssets(
      body: SpritePetAssets.body(dna),
      ears: SpritePetAssets.ears(dna),
      eyes: SpritePetAssets.eyes(dna),
      mouth: SpritePetAssets.mouth(dna),
      tail: SpritePetAssets.tail(dna),
    );

    return ClipRect(
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Z-order (canon v1): accBack → tail → body → ears → eyes → mouth → accFace → accHead → accNeck → accHand
            // Back accessories (behind pet)
            ..._buildAccessoryLayer(AccessorySlot.back, config.accBack),
            // Tail (back) - tinted
            if (assets.tail != null) _buildTintedPart(assets.tail!, config.tailBack, paletteColor),
            // Body - tinted
            _buildTintedPart(assets.body, config.body, paletteColor),
            // Ears - tinted
            _buildTintedPart(assets.ears, config.ears, paletteColor),
            // Eyes - no tint
            _buildPart(assets.eyes, config.eyes),
            // Mouth - no tint
            _buildPart(assets.mouth, config.mouth),
            // Face accessories (after mouth)
            ..._buildAccessoryLayer(AccessorySlot.face, config.accFace),
            // Head accessories
            ..._buildAccessoryLayer(AccessorySlot.head, config.accHead),
            // Neck accessories
            ..._buildAccessoryLayer(AccessorySlot.neck, config.accNeck),
            // Hand accessories (front)
            ..._buildAccessoryLayer(AccessorySlot.hand, config.accHand),
            // Debug slot guides overlay (only in debug mode)
            SlotGuideOverlay(config: config, size: size),
          ],
        ),
      ),
    );
  }

  /// Builds accessory layer for a specific slot.
  /// Returns empty list if no accessory equipped for this slot.
  List<Widget> _buildAccessoryLayer(AccessorySlot slot, SpritePartXform slotXform) {
    final cosmetics = pet.cosmetics;

    // Map AccessorySlot to cosmetic field
    final equippedId = switch (slot) {
      AccessorySlot.back => cosmetics.back,
      AccessorySlot.head => cosmetics.head,
      AccessorySlot.face => cosmetics.face,
      AccessorySlot.neck => cosmetics.neck,
      AccessorySlot.hand => cosmetics.hand,
    };

    if (equippedId == null) return [];

    // Find shop item by accessoryKey
    ShopItem? shopItem;
    try {
      shopItem = shopItems.firstWhere((item) => item.accessoryKey == equippedId.value);
    } catch (_) {
      return [];
    }

    final assetPath = shopItem.assetPath;
    if (assetPath == null || assetPath.isEmpty) return [];

    return [_buildAccessoryLayerWidget(assetPath, slotXform)];
  }

  Widget _buildAccessoryLayerWidget(String assetPath, SpritePartXform slotXform) {
    final image = Image.asset(
      assetPath,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      gaplessPlayback: true,
      errorBuilder: (context, error, stack) {
        // In release: return empty widget
        // In debug: show marker
        if (kDebugMode) {
          return _buildErrorPlaceholder(assetPath);
        }
        return const SizedBox.shrink();
      },
    );
    final transformed = _applyTransforms(image, slotXform);
    return Positioned.fill(child: Center(child: transformed));
  }

  Widget _buildPart(String asset, SpritePartXform xform) {
    final image = _buildImage(asset);
    final transformed = _applyTransforms(image, xform);

    return Positioned.fill(child: Center(child: transformed));
  }

  Widget _buildTintedPart(String asset, SpritePartXform xform, Color tint) {
    final image = _buildImage(asset);
    // Use BlendMode.modulate for softer tinting that preserves image details
    final tinted = ColorFiltered(
      colorFilter: ColorFilter.mode(tint.withAlpha(70), BlendMode.srcATop),
      child: image,
    );
    final transformed = _applyTransforms(tinted, xform);

    return Positioned.fill(child: Center(child: transformed));
  }

  Widget _buildImage(String asset) {
    return Image.asset(
      asset,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      gaplessPlayback: true,
      errorBuilder: (context, error, stack) => _buildErrorPlaceholder(asset),
    );
  }

  Widget _buildErrorPlaceholder(String asset) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.15),
        border: Border.all(color: Colors.red.withValues(alpha: 0.5)),
      ),
      child: Text(asset, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10)),
    );
  }

  Widget _applyTransforms(Widget child, SpritePartXform xform) {
    return Transform.translate(
      offset: xform.offset,
      child: Transform.rotate(
        angle: xform.rotation,
        child: Transform.scale(scale: xform.scale, child: child),
      ),
    );
  }
}

class _PetAssets {
  final String body;
  final String ears;
  final String eyes;
  final String mouth;
  final String? tail;

  const _PetAssets({
    required this.body,
    required this.ears,
    required this.eyes,
    required this.mouth,
    this.tail,
  });
}
