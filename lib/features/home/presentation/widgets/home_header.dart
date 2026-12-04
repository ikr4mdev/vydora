import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/config/app_constants.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_logo.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.onSettingsPressed,
  });

  final VoidCallback onSettingsPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        textDirection: TextDirection.ltr,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColorScheme.surfaceContainerHigh,
                    borderRadius: AppRadius.md,
                  ),
                  alignment: Alignment.center,
                  child: const AppLogo(
                    logoSize: AppSizes.iconLarge + 2,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppConstants.appName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.headingSmall,
                      ),
                      Text(
                        'Your private space',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.label.copyWith(
                          color: AppColorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          IconButton(
            onPressed: onSettingsPressed,
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            iconSize: AppSizes.iconMedium,
            style: IconButton.styleFrom(
              minimumSize: const Size(
                AppSizes.minimumTouchTarget,
                AppSizes.minimumTouchTarget,
              ),
              backgroundColor: AppColorScheme.surfaceContainer,
              foregroundColor: AppColorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
