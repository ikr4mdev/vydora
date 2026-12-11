import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_colors.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/core/widgets/app_icon_button.dart';

class BrowserBottomToolbar extends StatelessWidget {
  const BrowserBottomToolbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        border: Border(
          top: BorderSide(width: 1, color: AppColors.outlineVariant),
        ),
      ),
      child: SafeArea(
        child: Container(
          constraints: const BoxConstraints(
            maxWidth: 640,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              AppIconButton(
                foregroundColor: AppColorScheme.outline, // off
                icon: PhosphorIconsRegular.arrowLeft,
                onPressed: () {},
              ),
              AppIconButton(
                foregroundColor: AppColorScheme.outline, // off
                icon: PhosphorIconsRegular.arrowRight,
                onPressed: () {},
              ),
              AppIconButton(
                foregroundColor: AppColorScheme.onSurface,
                icon: PhosphorIconsRegular.bookmarkSimple,
                onPressed: () {},
              ),
              AppIconButton(
                foregroundColor: AppColorScheme.onSurface,
                icon: PhosphorIconsRegular.cards,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
