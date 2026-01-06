import "package:flutter/material.dart";

import "../../../domain/game/entity/game_config.dart";
import "../../../domain/pet/entity/pet.dart";
import "../sprite/pet_palettes.dart";
import "../sprite/sprite_pet_assets.dart";
import "../sprite/sprite_pet_stack_config.dart";

/// Renders pet as a stack of sprite images (PNG parts) using PetDna (morphology/face/appearance).
/// Layer order: tail (back) → body → ears → eyes → mouth (front).
/// All transforms come from SpritePetStackConfig.
/// Renders equipped accessories as overlays based on shop config.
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
            // Accessories overlays (after all pet parts)
            ..._buildAccessoryOverlays(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildAccessoryOverlays() {
    final overlays = <Widget>[];
    final cosmetics = pet.cosmetics;

    // Helper to find shop item by accessoryKey
    ShopItem? findItem(String? accessoryKey) {
      if (accessoryKey == null) return null;
      try {
        return shopItems.firstWhere((item) => item.accessoryKey == accessoryKey);
      } catch (_) {
        return null;
      }
    }

    // Render accessories by slot order (back → paws → body → head → face → hand)
    // Back accessories (behind body)
    final backItem = findItem(cosmetics.back?.value);
    if (backItem?.assetPath != null) {
      overlays.add(_buildAccessoryOverlay(backItem!.assetPath!, config.body));
    }

    // Paws accessories (before face)
    final pawsItem = findItem(cosmetics.paws?.value);
    if (pawsItem?.assetPath != null) {
      overlays.add(_buildAccessoryOverlay(pawsItem!.assetPath!, config.body));
    }

    // Head accessories (after ears)
    final headItem = findItem(cosmetics.head?.value);
    if (headItem?.assetPath != null) {
      overlays.add(_buildAccessoryOverlay(headItem!.assetPath!, config.ears));
    }

    // Face accessories (after eyes)
    final faceItem = findItem(cosmetics.face?.value);
    if (faceItem?.assetPath != null) {
      overlays.add(_buildAccessoryOverlay(faceItem!.assetPath!, config.eyes));
    }

    // Hand accessories (after mouth)
    final handItem = findItem(cosmetics.hand?.value);
    if (handItem?.assetPath != null) {
      overlays.add(_buildAccessoryOverlay(handItem!.assetPath!, config.mouth));
    }

    return overlays;
  }

  Widget _buildAccessoryOverlay(String assetPath, SpritePartXform xform) {
    final overlayImage = _buildImage(assetPath);
    final transformed = _applyTransforms(overlayImage, xform);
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
