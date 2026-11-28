import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_button.dart';

class WelcomeActions extends StatelessWidget {
  const WelcomeActions({
    super.key,
    required this.onGetStarted,
    required this.onRestoreBackup,
  });

  final VoidCallback onGetStarted;
  final VoidCallback onRestoreBackup;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,

      children: [
        AppButton(
          label: "Get Started",
          trailingIcon: Icons.arrow_right_alt,
          onPressed: onGetStarted,
        ),

        const SizedBox(height: AppSpacing.sm),
        TextButton(
          onPressed: onRestoreBackup,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Already have a vault? ',
                  style: AppTypography.body.copyWith(
                    color: AppColorScheme.onSurfaceVariant,
                  ),
                ),
                TextSpan(
                  text: 'Restore Backup',
                  style: AppTypography.body.copyWith(
                    color: AppColorScheme.tertiary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
