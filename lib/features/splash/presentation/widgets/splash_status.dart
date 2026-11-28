import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/config/app_constants.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

class SplashStatus extends StatelessWidget {
  const SplashStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      decoration: const BoxDecoration(
        color: AppColorScheme.surfaceContainerLow,
        borderRadius: AppRadius.full,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              color: AppColorScheme.actionAccent,
              shape: BoxShape.circle,
            ),
            child: SizedBox(
              width: 8,
              height: 8,
            ),
          ),
          const SizedBox(
            width: AppSpacing.sm,
          ),
          Text(
            AppConstants.splashStatus,
            style: AppTypography.label.copyWith(
              color: AppColorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
