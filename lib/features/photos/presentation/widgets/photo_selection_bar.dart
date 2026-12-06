import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_colors.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_divider.dart';
import 'package:vydora/core/widgets/app_icon_button.dart';

class PhotoSelectionBar extends StatelessWidget {
  const PhotoSelectionBar({super.key, required this.selectedCount});

  final int selectedCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppDivider(
          thickness: 1,
          color: AppColors.surfaceContainer,
        ),
        Center(
          child: Text(
            "$selectedCount selected",
            style: AppTypography.body.copyWith(
              color: AppColorScheme.onSurface,
            ),
          ),
        ),
        AppDivider(
          thickness: 1,
          color: AppColors.surfaceContainer,
        ),
        const SizedBox(
          height: AppSpacing.lg,
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: AppRadius.full,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: AppSpacing.xs,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            mainAxisSize: MainAxisSize.max,
            children: [
              _PhotoSelectionBarItems(
                icon: Icons.file_download,
                label: 'Export',
                onPressed: () {},
              ),
              _PhotoSelectionBarItems(
                icon: Icons.create_new_folder,
                label: 'Add to Album',
                onPressed: () {},
              ),
              _PhotoSelectionBarItems(
                icon: Icons.delete,
                label: 'Delete',
                onPressed: () {},
                color: AppColorScheme.error,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PhotoSelectionBarItems extends StatelessWidget {
  const _PhotoSelectionBarItems({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.color = AppColorScheme.onSurface,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AppIconButton(
      icon: icon,
      tooltip: label,
      size: AppSizes.iconMedium,
      foregroundColor: color,
      onPressed: onPressed,
    );
  }
}
