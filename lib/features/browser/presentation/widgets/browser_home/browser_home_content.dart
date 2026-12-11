import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/browser/presentation/utils/constants/browser_home_constants.dart';
import 'package:vydora/features/browser/presentation/widgets/browser_home/browser_bookmarks.dart';
import 'package:vydora/features/browser/presentation/widgets/browser_home/browser_recently_visited.dart';
import 'package:vydora/features/browser/presentation/widgets/browser_home/browser_shortcuts.dart';

class BrowserHomeContent extends StatelessWidget {
  const BrowserHomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: AppSpacing.screenHorizontalPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: AppSpacing.lg,
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  BrowserHomeIcons.shield,
                  size: AppSizes.iconLarge,
                  color: AppColorScheme.actionAccent,
                ),
                const SizedBox(
                  width: AppSpacing.sm,
                ),
                Text(
                  BrowserHomeConstants.title,
                  style: AppTypography.headingLarge.copyWith(
                    color: AppColorScheme.onSurface,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: AppSpacing.lg,
            ),

            const BrowserShortcuts(),

            const SizedBox(
              height: AppSpacing.lg,
            ),

            const BrowserBookmarks(),

            const SizedBox(
              height: AppSpacing.lg,
            ),

            const BrowserRecentlyVisited(),
          ],
        ),
      ),
    );
  }
}
