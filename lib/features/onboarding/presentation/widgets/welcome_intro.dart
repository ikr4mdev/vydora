import 'package:flutter/widgets.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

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
            color: AppColorScheme.surfaceContainerLowest,
            borderRadius: AppRadius.sm,
          ),
          child: Text(
            "PRIVACY FIRST",
            style: AppTypography.label.copyWith(
              color: AppColorScheme.tertiary,
            ),
          ),
        ),
        const SizedBox(
          height: AppSpacing.xs,
        ),
        Text(
          'Your privacy. Your space.',
          style: AppTypography.headingLarge.copyWith(
            color: AppColorScheme.onSurface,
          ),
        ),
        const SizedBox(
          height: AppSpacing.xs,
        ),
        Text(
          'A dedicated space for your photos, videos, and documents. Keep the files that matter organized in your personal vault.',
          style: AppTypography.body.copyWith(
            color: AppColorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
