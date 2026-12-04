import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/config/app_constants.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_logo.dart';
import 'package:vydora/features/onboarding/presentation/constants/welcome_constants.dart';

class WelcomeHeader extends StatelessWidget {
  const WelcomeHeader({super.key, required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppSizes.iconXLarge,
              height: AppSizes.iconXLarge,
              decoration: BoxDecoration(
                color: AppColorScheme.surfaceContainerHigh,
                borderRadius: AppRadius.xsm,
              ),
              child: const Center(
                child: AppLogo(logoSize: AppSizes.iconMedium + 2),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              AppConstants.appName,
              style: AppTypography.headingMedium.copyWith(
                letterSpacing: 1,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: onSkip,
          child: Text(
            WelcomeConstants.skip,
            style: AppTypography.button,
          ),
        ),
      ],
    );
  }
}
