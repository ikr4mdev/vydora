import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/config/app_constants.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

class SplashFooter extends StatelessWidget {
  const SplashFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Security information line
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          decoration: const BoxDecoration(
            color: AppColorScheme.surfaceContainerLow,
            borderRadius: AppRadius.md,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                height: 8,
                width: 8,
                decoration: const BoxDecoration(
                  color: AppColorScheme.actionAccent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(
                width: AppSpacing.sm,
              ),
              Flexible(
                child: Text(
                  'PRIVATE VAULT • LOCAL STORAGE',
                  style: AppTypography.label.copyWith(
                    color: AppColorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        // Bottom metadata row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppConstants.appName,
              style: AppTypography.label.copyWith(
                color: AppColorScheme.onSurfaceVariant,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.gpp_good_outlined,
                  size: AppSizes.iconXSmall + 2,
                  color: AppColorScheme.onSurfaceVariant,
                ),
                const SizedBox(
                  width: AppSpacing.xs,
                ),
                Flexible(
                  child: Text(
                    "v${AppConstants.appVersion}",
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: AppTypography.label.copyWith(
                      color: AppColorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
