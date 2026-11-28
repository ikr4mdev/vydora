import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/config/app_constants.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_logo.dart';

class WelcomeHeader extends StatelessWidget {
  const WelcomeHeader({super.key, required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColorScheme.surfaceContainerHigh,
                borderRadius: AppRadius.sm,
              ),
              child: Center(
                child: const AppLogo(logoSize: 22),
              ),
            ),
            const SizedBox(
              width: AppSpacing.sm,
            ),
            Text(
              AppConstants.appName,
              style: AppTypography.headingSmall.copyWith(
                letterSpacing: 1,
              ),
            ),
          ],
        ),

        TextButton(
          onPressed: onSkip,
          child: Text(
            "Skip",
            style: AppTypography.button,
          ),
        ),
      ],
    );
  }
}
