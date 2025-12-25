import 'package:flutter/material.dart';

extension ColorSchemeExt on ColorScheme {
  Color get primaryContainer =>
      Color.alphaBlend(primary.withValues(alpha: .12), surface);
  Color get surfaceVariant => Color.lerp(surface, onSurfaceVariant, 0.12)!;
  Color get borderColor => Color.lerp(outline, onSurfaceVariant, 0.5)!;
  Color get textDark => onSurface;
  Color get textLight => onSurfaceVariant;
}
