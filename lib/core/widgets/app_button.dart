import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.trailingIcon,
    this.isLoading = false,
    this.iconSize,
    this.backgroundColor = AppColorScheme.actionAccent,
    this.foregroundColor = AppColorScheme.onPrimary,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? trailingIcon;
  final bool isLoading;
  final double? iconSize;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = isLoading ? null : onPressed;

    return SizedBox(
      height: AppSizes.buttonHeight,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: effectiveOnPressed,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppColorScheme.surfaceContainerHigh;
            }
            return backgroundColor;
          }),
          // Apply the same logic for text and icons
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppColorScheme.onSurfaceVariant;
            }
            return foregroundColor;
          }),
          elevation: const WidgetStatePropertyAll(0),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: AppRadius.md),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: AppSizes.loadingIndicator,
                width: AppSizes.loadingIndicator,
                child: CircularProgressIndicator(
                  strokeWidth: 2,

                  color: effectiveOnPressed == null
                      ? AppColorScheme.onSurfaceVariant
                      : AppColorScheme.onPrimary,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: AppTypography.button,
                  ),
                  if (trailingIcon != null) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Icon(
                      trailingIcon,
                      size: iconSize ?? AppSizes.iconLarge,
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
