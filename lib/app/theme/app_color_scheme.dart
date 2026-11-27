import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_colors.dart';

abstract final class AppColorScheme {
  const AppColorScheme._();

  // --- Base surfaces ---

  static const Color background = AppColors.background;
  static const Color surface = AppColors.surface;

  static const Color surfaceContainerLowest = AppColors.surfaceContainerLowest;

  static const Color surfaceContainerLow = AppColors.surfaceContainerLow;

  static const Color surfaceContainer = AppColors.surfaceContainer;

  static const Color surfaceContainerHigh = AppColors.surfaceContainerHigh;

  static const Color surfaceContainerHighest =
      AppColors.surfaceContainerHighest;

  // --- Primary and secondary colors ---

  static const Color primary = AppColors.primary;
  static const Color onPrimary = AppColors.onPrimary;

  static const Color tertiary = AppColors.tertiary;
  static const Color actionAccent = AppColors.actionAccent;

  // --- Text colors ---

  static const Color onSurface = AppColors.onSurface;
  static const Color onSurfaceVariant = AppColors.onSurfaceVariant;

  // --- Borders ---

  static const Color outline = AppColors.outline;
  static const Color outlineVariant = AppColors.outlineVariant;

  // --- Status colors ---

  static const Color error = AppColors.error;
  static const Color errorContainer = AppColors.errorContainer;
}
