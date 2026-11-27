import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  const AppColors._();

  // --- Base surfaces ---

  static const Color background = Color(0xFF14121E);
  static const Color surface = Color(0xFF14121E);

  static const Color surfaceContainerLowest = Color(0xFF0F0C19);
  static const Color surfaceContainerLow = Color(0xFF1D1A27);
  static const Color surfaceContainer = Color(0xFF211E2B);
  static const Color surfaceContainerHigh = Color(0xFF2B2835);
  static const Color surfaceContainerHighest = Color(0xFF363341);

  // --- Primary and secondary colors ---

  static const Color primary = Color(0xFFCAC4D0);
  static const Color onPrimary = Color(0xFF322F38);

  static const Color tertiary = Color(0xFFD5BAFF);

  // Purple action accent used by selected actions and highlights.
  static const Color actionAccent = Color(0xFF9A5BFE);

  // --- Text colors ---

  static const Color onSurface = Color(0xFFE6DFF2);
  static const Color onSurfaceVariant = Color(0xFFC9C5CB);

  // --- Borders ---

  static const Color outline = Color(0xFF938F95);
  static const Color outlineVariant = Color(0xFF48464B);

  // --- Status colors ---

  static const Color error = Color(0xFFFFB4AB);
  static const Color errorContainer = Color(0xFF93000A);
}
