import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/videos/presentation/extensions/video_sort_option_labels.dart';
import 'package:vydora/features/videos/presentation/utils/video_sorter.dart';

class VideoSortMenu extends StatelessWidget {
  const VideoSortMenu({
    super.key,
    required this.selectedOption,
    required this.onChanged,
  });

  final VideoSortOption selectedOption;
  final ValueChanged<VideoSortOption> onChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<VideoSortOption>(
      initialValue: selectedOption,
      tooltip: 'Sort videos',
      position: PopupMenuPosition.under,
      onSelected: onChanged,
      itemBuilder: (context) {
        return VideoSortOption.values.map((option) {
          final isSelected = option == selectedOption;
          return PopupMenuItem<VideoSortOption>(
            value: option,
            child: Row(
              children: [
                SizedBox(
                  width: AppSizes.iconMedium,
                  child: isSelected
                      ? Icon(
                          Icons.check,
                          size: AppSizes.iconMedium,
                          color: AppColorScheme.primary,
                        )
                      : null,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    option.sortLabel,
                    style: AppTypography.body,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          );
        }).toList();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            Icon(
              Icons.sort,
              size: AppSizes.iconMedium,
              color: AppColorScheme.onSurface,
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              'Sort by:',
              style: AppTypography.body.copyWith(
                color: AppColorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),

            Flexible(
              child: Text(
                selectedOption.sortLabel,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: AppTypography.body.copyWith(
                  color: AppColorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Icon(
              Icons.keyboard_arrow_down,
              size: AppSizes.iconMedium,
              color: AppColorScheme.onSurface,
            ),
          ],
        ),
      ),
    );
  }
}
