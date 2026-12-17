import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/browser/presentation/utils/constants/browser_home_constants.dart';

class BrowserHomeHeader extends StatelessWidget {
  const BrowserHomeHeader({super.key, required this.title, this.onViewAll});

  final String title;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: AppTypography.headingSmall,
          ),
        ),
        TextButton(
          onPressed: onViewAll,
          child: Row(
            children: [
              Text(
                BrowserHomeConstants.viewAllBookmarks,
                style: AppTypography.secondary.copyWith(
                  color: AppColorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Icon(
                BrowserHomeIcons.viewAll,
                size: AppSizes.iconSmall,
                color: AppColorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
