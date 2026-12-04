import 'package:flutter/widgets.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/onboarding/presentation/constants/welcome_constants.dart';

class WelcomeIntro extends StatelessWidget {
  const WelcomeIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          decoration: BoxDecoration(
            color: AppColorScheme.onPrimary,
            borderRadius: AppRadius.sm,
          ),
          child: Text(
            WelcomeConstants.introEyebrow,
            style: AppTypography.pill.copyWith(
              color: AppColorScheme.tertiary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          WelcomeConstants.introTitle,
          style: AppTypography.headingMedium.copyWith(
            color: AppColorScheme.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          WelcomeConstants.introDescription,
          style: AppTypography.secondary.copyWith(
            color: AppColorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
