import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

class BiometricProgress extends StatelessWidget {
  const BiometricProgress({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: AppColorScheme.surfaceContainerHigh,
            borderRadius: AppRadius.full,
          ),
          child: Text(
            'STEP 3 OF 3',
            style: AppTypography.label.copyWith(
              color: AppColorScheme.onSurfaceVariant,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}
