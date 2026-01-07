import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:temo_one/core/utils/logger.dart";

/// Widget that displays an accessory preview (sprite-first).
/// Shows Image.asset if assetPath is provided, otherwise shows placeholder.
class AccessoryPreview extends StatelessWidget {
  const AccessoryPreview({required this.accessoryId, this.size = 80.0, this.assetPath, super.key});

  final String accessoryId;
  final double size;
  final String? assetPath;

  @override
  Widget build(BuildContext context) {
    // If assetPath is null or empty, show placeholder
    if (assetPath == null || assetPath!.isEmpty) {
      return _buildPlaceholder(context);
    }
    // Try to load sprite image
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        assetPath!,
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          logger.wtf("error: $error, stackTrace: $stackTrace");
          // In release: return empty widget (no visual error)
          // In debug: show placeholder for debugging
          if (kDebugMode) {
            return _buildPlaceholder(context);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // "Soon" style placeholder: neutral container with subtle border
    return SizedBox(
      width: size,
      height: size,
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: colorScheme.onSurface.withValues(alpha: 0.1), width: 1.0),
        ),
        child: Center(
          child: Icon(
            Icons.help_outline,
            size: size * 0.4,
            color: colorScheme.onSurface.withValues(alpha: 0.4),
          ),
        ),
      ),
    );
  }
}
