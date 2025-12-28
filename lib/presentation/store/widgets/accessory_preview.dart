import "package:flutter/material.dart";
import "package:temo_one/core/di/injection.dart";
import "package:temo_one/domain/pet/entity/pet_dna.dart";
import "package:temo_one/domain/pet/value_object/argb_color.dart";
import "package:temo_one/presentation/pet/rendering/accessories/accessory.dart";
import "package:temo_one/presentation/pet/rendering/accessories/accessory_registry.dart";
import "package:temo_one/presentation/pet/rendering/anim/pet_anim_params.dart";
import "package:temo_one/presentation/pet/rendering/constants/rendering_constants.dart";
import "package:temo_one/presentation/pet/rendering/layout/pet_anchors.dart";
import "package:temo_one/presentation/pet/rendering/layout/pet_layout.dart";
import "package:temo_one/presentation/pet/rendering/model/pet_anchor.dart";
import "package:temo_one/presentation/pet/rendering/style/pet_paint_factory.dart";

/// Widget that displays a standalone visual preview of an accessory.
class AccessoryPreview extends StatelessWidget {
  const AccessoryPreview({required this.accessoryId, this.size = 80.0, super.key});

  final String accessoryId;
  final double size;

  @override
  Widget build(BuildContext context) {
    final registry = getIt<AccessoryRegistry>();
    final accessory = registry.byId(accessoryId);

    if (accessory == null) {
      return SizedBox(
        width: size,
        height: size,
        child: Center(
          child: Icon(
            Icons.help_outline,
            size: size * 0.6,
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      );
    }

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _AccessoryPreviewPainter(accessory: accessory, size: size),
      ),
    );
  }
}

class _AccessoryPreviewPainter extends CustomPainter {
  _AccessoryPreviewPainter({required this.accessory, required this.size});

  final Accessory accessory;
  final double size;

  // Default head scale for preview (midpoint between min and max)
  static const double _defaultHeadScale = 1.15;

  // Scale factor: layout uses normalized coordinates (0-1 range)
  // Scale by size * 2 to maximize accessory size within widget bounds
  static const double _scaleMultiplier = 2.0;

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final scale = size * _scaleMultiplier;
    final center = Offset(canvasSize.width / 2, canvasSize.height / 2);

    final layout = _buildPreviewLayout(center);
    final paints = _buildPreviewPaints();
    final dna = _buildPreviewDna();
    final anim = _buildPreviewAnim();

    // Transform canvas: center and scale
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(scale, scale);

    // Paint the accessory
    accessory.paint(canvas: canvas, layout: layout, paints: paints, dna: dna, anim: anim);

    canvas.restore();
  }

  PetLayoutData _buildPreviewLayout(Offset center) {
    // Create minimal layout with default normalized dimensions
    final bodyW = RenderingConstants.bodyWidthBase;
    final bodyH = RenderingConstants.bodyHeightBase;
    final bodyCenter = RenderingConstants.bodyCenterOffset;
    final bodyRect = Rect.fromCenter(center: bodyCenter, width: bodyW, height: bodyH);

    final headW = RenderingConstants.headWidthBase;
    final headH = RenderingConstants.headHeightBase;
    final headW_scaled = headW * _defaultHeadScale;
    final headH_scaled = headH * _defaultHeadScale;
    final headCenter = Offset(
      0.0,
      bodyRect.top + headH_scaled * RenderingConstants.headCenterOffsetY,
    );
    final headRect = Rect.fromCenter(center: headCenter, width: headW_scaled, height: headH_scaled);

    final groundY = bodyRect.bottom + RenderingConstants.groundYOffset;

    // Create anchors that accessories might need
    final frontK = RenderingConstants.frontPawHorizontalK;
    final anchors = PetAnchors({
      PetAnchor.headTop: Offset(headRect.center.dx, headRect.top),
      PetAnchor.headCenter: headRect.center,
      PetAnchor.faceCenter: headRect.center.translate(
        0,
        headRect.height * RenderingConstants.faceCenterVerticalOffset,
      ),
      PetAnchor.neckCenter: Offset(0, (headRect.bottom + bodyRect.top) * 0.5),
      PetAnchor.leftFrontPaw: Offset(
        bodyRect.left + bodyRect.width * frontK,
        bodyRect.bottom - bodyRect.height * RenderingConstants.frontPawVerticalOffset.abs(),
      ),
      PetAnchor.rightFrontPaw: Offset(
        bodyRect.right - bodyRect.width * frontK,
        bodyRect.bottom - bodyRect.height * RenderingConstants.frontPawVerticalOffset.abs(),
      ),
    });

    return PetLayoutData(
      bodyRect: bodyRect,
      headRect: headRect,
      groundY: groundY,
      anchors: anchors,
    );
  }

  PetPaints _buildPreviewPaints() {
    return PetPaints(
      base: const Color(0xFFF5E6D3), // neutral beige
      secondary: const Color(0xFFE8D5C4), // lighter beige
      accent: const Color(0xFF8B6F47), // brown for accessories
      belly: const Color(0xFFFAF5F0), // cream
      muzzle: const Color(0xFFFFF8F3), // near white
      blush: const Color(0xFFFFB3C7), // soft pink
      sclera: const Color(0xFFF8F8F8), // near white
      pupil: const Color(0xFF2C2C2C), // dark gray
      pattern: const Color(0xFFE0D0C0), // light beige
      outlineStrength: 0.8,
      shadowStrength: 0.5,
      highlightStrength: 0.6,
      blushStrength: 0.35,
    );
  }

  PetDna _buildPreviewDna() {
    return PetDna(
      dnaVersion: 1,
      palette: PetColorPalette(
        base: ArgbColor(0xFFF5E6D3),
        secondary: ArgbColor(0xFFE8D5C4),
        accent: ArgbColor(0xFF8B6F47),
        belly: ArgbColor(0xFFFAF5F0),
        muzzle: ArgbColor(0xFFFFF8F3),
        blush: ArgbColor(0xFFFFB3C7),
        eyeSclera: ArgbColor(0xFFF8F8F8),
        pupil: ArgbColor(0xFF2C2C2C),
        pattern: ArgbColor(0xFFE0D0C0),
      ),
      morphology: const PetMorphology(),
      face: const PetFaceDna(),
      pattern: const PetPatternDna(),
      style: const PetRenderStyle(
        outlineStrength: 0.8,
        shadowStrength: 0.5,
        highlightStrength: 0.6,
        blushStrength: 0.35,
      ),
    );
  }

  PetAnimParams _buildPreviewAnim() {
    // Static animation params (no animation in preview)
    return const PetAnimParams(idleT: 0.0, bob: 0.0, breath: 0.5, blink: 0.0);
  }

  @override
  bool shouldRepaint(_AccessoryPreviewPainter oldDelegate) => false;
}
