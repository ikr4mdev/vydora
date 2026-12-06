import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_colors.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

class EmptyContainer extends StatelessWidget {
  const EmptyContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColorScheme.surfaceContainerHigh,
            borderRadius: AppRadius.md,
          ),
          child: Icon(
            Icons.photo_library_outlined,
            size: AppSizes.iconXLarge,
            color: AppColorScheme.onSurface,
          ),
        ),
        const SizedBox(
          height: AppSpacing.sm,
        ),
        Text(
          "No Photos Yet",
          style: AppTypography.headingMedium,
        ),
        const SizedBox(
          height: AppSpacing.lg,
        ),
        Text(
          "Import photos using the + button above to keep them in your private vault.",
          style: AppTypography.body.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
