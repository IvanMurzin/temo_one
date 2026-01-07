import "package:flutter/foundation.dart";
import "package:flutter/material.dart";

import "sprite_pet_stack_config.dart";

/// Debug overlay that shows slot guide rectangles for tuning accessory positions.
/// Only visible in debug mode when showSlotGuides is true.
/// Labels are optional and only shown when showSlotGuideLabels is true.
class SlotGuideOverlay extends StatelessWidget {
  final SpritePetStackConfig config;
  final double size;
  final bool showSlotGuides;
  final bool showSlotGuideLabels;

  const SlotGuideOverlay({
    super.key,
    required this.config,
    required this.size,
    this.showSlotGuides = false,
    this.showSlotGuideLabels = false,
  });

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode || !showSlotGuides) {
      return const SizedBox.shrink();
    }

    // Use neutral color for all guides (no color coding)
    const guideColor = Colors.grey;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        _buildSlotGuide("Back", config.accBack, guideColor),
        _buildSlotGuide("Head", config.accHead, guideColor),
        _buildSlotGuide("Face", config.accFace, guideColor),
        _buildSlotGuide("Neck", config.accNeck, guideColor),
        _buildSlotGuide("Hand", config.accHand, guideColor),
      ],
    );
  }

  Widget _buildSlotGuide(String label, SpritePartXform xform, Color color) {
    // Fixed size for guide rectangle (can be adjusted based on scale if needed)
    const guideSize = 120.0;
    final scaledSize = guideSize * xform.scale;

    return Positioned.fill(
      child: Center(
        child: Transform.translate(
          offset: xform.offset,
          child: Transform.rotate(
            angle: xform.rotation,
            child: Container(
              width: scaledSize,
              height: scaledSize,
              decoration: BoxDecoration(
                border: Border.all(
                  color: color.withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              child: showSlotGuideLabels
                  ? Center(
                      child: Text(
                        label,
                        style: TextStyle(
                          color: color.withValues(alpha: 0.6),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}

