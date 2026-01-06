import "package:flutter/material.dart";

/// Widget that displays an accessory preview (sprite-first).
/// Shows Image.asset if assetPath is provided, otherwise shows placeholder.
class AccessoryPreview extends StatelessWidget {
  const AccessoryPreview({required this.accessoryId, this.size = 80.0, this.assetPath, super.key});

  final String accessoryId;
  final double size;
  final String? assetPath;

  @override
  Widget build(BuildContext context) {
    // If assetPath is provided, try to load sprite image
    if (assetPath != null && assetPath!.isNotEmpty) {
      return SizedBox(
        width: size,
        height: size,
        child: Image.asset(
          assetPath!,
          width: size,
          height: size,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Fallback to placeholder if asset fails to load
            return _buildPlaceholder(context);
          },
        ),
      );
    }

    // No assetPath: show placeholder
    return _buildPlaceholder(context);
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
