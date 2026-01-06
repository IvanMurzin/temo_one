import "package:flutter/material.dart";

/// Pet color palettes for tinting body/ears/tail sprites.
/// Each palette is a Color that will be used as a tint via ColorFiltered.
/// paletteId selects palette via modulo: paletteId % kPetPalettes.length
const List<Color> kPetPalettes = [
  // Palette 0: Warm beige (default)
  Color(0xFFFFE5C4), // #FFE5C4

  // Palette 1: Soft pink
  Color(0xFFFFD4E5), // #FFD4E5

  // Palette 2: Pastel blue
  Color(0xFFB8E6FF), // #B8E6FF

  // Palette 3: Mint green
  Color(0xFFC8F5E0), // #C8F5E0

  // Palette 4: Lavender
  Color(0xFFE5D4FF), // #E5D4FF

  // Palette 5: Peach
  Color(0xFFFFD4B8), // #FFD4B8

  // Palette 6: Sky blue
  Color(0xFFB8D4FF), // #B8D4FF

  // Palette 7: Soft yellow
  Color(0xFFFFF4B8), // #FFF4B8

  // Palette 8: Rose
  Color(0xFFFFB8C8), // #FFB8C8

  // Palette 9: Aqua
  Color(0xFFB8FFE5), // #B8FFE5

  // Palette 10: Cream
  Color(0xFFFFF8E5), // #FFF8E5

  // Palette 11: Lilac
  Color(0xFFE5B8FF), // #E5B8FF

  // Palette 12: Coral
  Color(0xFFFFB8A8), // #FFB8A8

  // Palette 13: Turquoise
  Color(0xFFB8FFD4), // #B8FFD4

  // Palette 14: Apricot
  Color(0xFFFFE5B8), // #FFE5B8

  // Palette 15: Periwinkle
  Color(0xFFD4B8FF), // #D4B8FF
];

/// Returns palette color for given paletteId (deterministic).
Color getPaletteColor(int paletteId) {
  return kPetPalettes[paletteId % kPetPalettes.length];
}


