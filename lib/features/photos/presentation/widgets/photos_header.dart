import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_icon_button.dart';

class PhotosHeader extends StatelessWidget {
  const PhotosHeader({
    super.key,
    required this.isSelectionMode,
    required this.onBackPressed,
    required this.onSelectPressed,
    required this.onImportPressed,
  });

  final bool isSelectionMode;
  final VoidCallback onBackPressed;
  final VoidCallback onSelectPressed;
  final VoidCallback onImportPressed;

  static const double _actionButtonHeight = 40;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppIconButton(
              icon: Icons.arrow_back_ios_new,
              onPressed: onBackPressed,
            ),
            const SizedBox(
              width: AppSpacing.sm,
            ),
            Text(
              "Photos",
              style: AppTypography.headingSmall,
            ),
          ],
        ),

        Row(
          children: [
            InkWell(
              onTap: onSelectPressed,
              borderRadius: AppRadius.sm,
              child: Container(
                alignment: Alignment.center,
                height: _actionButtonHeight,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColorScheme.surfaceContainer,
                  borderRadius: AppRadius.sm,
                ),
                child: Text(
                  isSelectionMode ? "Done" : "Select",
                  style: AppTypography.button,
                ),
              ),
            ),
            if (!isSelectionMode) ...[
              const SizedBox(
                width: AppSpacing.sm,
              ),
              AppIconButton(
                icon: Icons.add,
                backgroundColor: AppColorScheme.actionAccent,
                foregroundColor: AppColorScheme.onSurface,
                onPressed: onImportPressed,
                circle: false,
                buttonSize: _actionButtonHeight,
              ),
            ],
          ],
        ),
      ],
    );
  }
}
