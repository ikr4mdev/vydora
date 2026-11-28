import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/config/app_constants.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

class SplashBrandText extends StatelessWidget {
  const SplashBrandText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          AppConstants.appName,
          style: AppTypography.headingLarge.copyWith(
            letterSpacing: 7,
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        const SizedBox(
          height: AppSpacing.xs,
        ),
        Text(
          AppConstants.appTagline,
          style: AppTypography.secondary.copyWith(
            color: AppColorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
      ],
    );
  }
}
