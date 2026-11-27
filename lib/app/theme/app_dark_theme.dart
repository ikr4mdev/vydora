import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

abstract final class AppDarkTheme {
  const AppDarkTheme._();

  static ThemeData get theme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColorScheme.background,

    colorScheme: ColorScheme.dark(
      primary: AppColorScheme.primary,
      onPrimary: AppColorScheme.onPrimary,

      secondary: AppColorScheme.onSurfaceVariant,
      onSecondary: AppColorScheme.background,

      tertiary: AppColorScheme.tertiary,
      onTertiaryContainer: AppColorScheme.actionAccent,

      surface: AppColorScheme.surface,
      onSurface: AppColorScheme.onSurface,
      onSurfaceVariant: AppColorScheme.onSurfaceVariant,

      outline: AppColorScheme.outline,
      outlineVariant: AppColorScheme.outlineVariant,

      error: AppColorScheme.error,
      errorContainer: AppColorScheme.errorContainer,
    ),

    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: AppColorScheme.surfaceContainerLow,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.lg,
      ),
      hintStyle: AppTypography.secondary.copyWith(
        color: AppColorScheme.onSurfaceVariant,
      ),
      labelStyle: AppTypography.secondary.copyWith(
        color: AppColorScheme.onSurfaceVariant,
      ),
      floatingLabelStyle: AppTypography.secondary.copyWith(
        color: AppColorScheme.actionAccent,
      ),
      prefixIconColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColorScheme.outline;
        }

        if (states.contains(WidgetState.error)) {
          return AppColorScheme.error;
        }

        if (states.contains(WidgetState.focused)) {
          return AppColorScheme.actionAccent;
        }

        return AppColorScheme.onSurfaceVariant;
      }),
      suffixIconColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColorScheme.outline;
        }

        if (states.contains(WidgetState.error)) {
          return AppColorScheme.error;
        }

        if (states.contains(WidgetState.focused)) {
          return AppColorScheme.actionAccent;
        }

        return AppColorScheme.onSurfaceVariant;
      }),
      errorStyle: AppTypography.secondary.copyWith(color: AppColorScheme.error),
      helperStyle: AppTypography.label.copyWith(
        color: AppColorScheme.onSurfaceVariant,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.md,
        borderSide: BorderSide(width: 1, color: AppColorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.md,
        borderSide: BorderSide(width: 1.5, color: AppColorScheme.actionAccent),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.md,
        borderSide: BorderSide(width: 1, color: AppColorScheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: AppRadius.md,
        borderSide: BorderSide(width: 1, color: AppColorScheme.error),
      ),
    ),

    fontFamily: 'Inter',

    textTheme:
        TextTheme(
          headlineLarge: AppTypography.headingLarge,
          headlineMedium: AppTypography.headingMedium,
          headlineSmall: AppTypography.headingSmall,
          bodyLarge: AppTypography.body,
          bodyMedium: AppTypography.secondary,
          labelLarge: AppTypography.button,
          labelSmall: AppTypography.label,
        ).apply(
          // ADD THIS BACK
          displayColor: AppColorScheme.onSurface,
          bodyColor: AppColorScheme.onSurface,
        ),
  );
}
