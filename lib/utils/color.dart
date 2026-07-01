import 'package:flutter/material.dart';

/// Checks if a dominant color is too dark and mixes it with white if needed.
Color visibleOnDark(Color color) {
  if (color.computeLuminance() >= 0.25) {
    return color;
  }
  return Color.alphaBlend(Colors.white.withValues(alpha: 0.45), color);
}
