import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_divider.dart';
import 'package:vydora/core/widgets/app_icon_button.dart';

class AppMediaHeader extends StatelessWidget {
  const AppMediaHeader({
    super.key,
    required this.title,
    required this.isSelectionMode,
    required this.canSelect,
    required this.onBackPressed,
    required this.onSelectPressed,
    required this.onImportPressed,
    this.selectedCount = 0,
  });

  final String title;
  final int selectedCount;
  final bool isSelectionMode;
  final bool canSelect;
  final VoidCallback onBackPressed;
  final VoidCallback onSelectPressed;
  final VoidCallback onImportPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _LeftActions(
              title: title,
              onBackPressed: onBackPressed,
              selectedCount: selectedCount,
              isSelectionMode: isSelectionMode,
            ),

            _RightActions(
              onSelectPressed: onSelectPressed,
              onImportPressed: onImportPressed,
              isSelectionMode: isSelectionMode,
              canSelect: canSelect,
            ),
          ],
        ),

        const AppDivider(
          color: AppColorScheme.outlineVariant,
          thickness: 0.5,
        ),
      ],
    );
  }
}

class _LeftActions extends StatelessWidget {
  const _LeftActions({
    required this.title,
    required this.onBackPressed,
    this.selectedCount = 0,
    required this.isSelectionMode,
  });

  final String title;
  final VoidCallback onBackPressed;
  final int selectedCount;
  final bool isSelectionMode;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppIconButton(
            size: AppSizes.iconMedium,
            icon: Icons.arrow_back_ios_new,
            buttonSize: AppSizes.sButtonHeight,
            foregroundColor: AppColorScheme.onSurface,
            tooltip: 'Back',
            onPressed: onBackPressed,
          ),
          const SizedBox(
            width: AppSpacing.xs,
          ),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: AppTypography.headingSmall.copyWith(
                    color: AppColorScheme.onSurface,
                  ),
                ),
                if (isSelectionMode && selectedCount > 0) ...[
                  const SizedBox(
                    height: AppSpacing.xs,
                  ),
                  Text(
                    "$selectedCount selected",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: AppTypography.label.copyWith(
                      color: AppColorScheme.actionAccent,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RightActions extends StatelessWidget {
  const _RightActions({
    required this.onSelectPressed,
    required this.onImportPressed,
    required this.isSelectionMode,
    required this.canSelect,
  });

  final VoidCallback onSelectPressed;
  final VoidCallback onImportPressed;
  final bool isSelectionMode;
  final bool canSelect;

  @override
  Widget build(BuildContext context) {
    final bool selectEnabled = isSelectionMode || canSelect;

    final Color selectBackground = !selectEnabled
        ? AppColorScheme.surfaceContainerLowest
        : isSelectionMode
        ? AppColorScheme.surfaceContainerHigh
        : AppColorScheme.surfaceContainer;

    final Color selectForeground = !selectEnabled
        ? AppColorScheme.onSurfaceVariant.withValues(alpha: 0.5)
        : isSelectionMode
        ? AppColorScheme.tertiary
        : AppColorScheme.onSurface;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: selectBackground,
          borderRadius: AppRadius.sm,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: selectEnabled ? onSelectPressed : null,
            borderRadius: AppRadius.sm,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AppSizes.sButtonHeight,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                ),
                child: Center(
                  widthFactor: 1,
                  heightFactor: 1,
                  child: Text(
                    isSelectionMode ? 'Done' : 'Select',
                    style: AppTypography.button.copyWith(
                      color: selectForeground,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        if (!isSelectionMode) ...[
          const SizedBox(
            width: AppSpacing.sm,
          ),
          AppIconButton(
            icon: Icons.file_upload,
            backgroundColor: AppColorScheme.actionAccent,
            foregroundColor: AppColorScheme.tertiary,
            buttonSize: AppSizes.sButtonHeight,
            circle: false,
            tooltip: 'Import',
            onPressed: onImportPressed,
          ),
        ],
      ],
    );
  }
}
