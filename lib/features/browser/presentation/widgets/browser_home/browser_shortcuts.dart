import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_card.dart';
import 'package:vydora/features/browser/presentation/models/browser_shortcut.dart';
import 'package:vydora/features/browser/presentation/utils/constants/browser_home_constants.dart';

class BrowserShortcuts extends StatelessWidget {
  const BrowserShortcuts({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ...List.generate(
          BrowserHomeConstants.shortcuts.length,
          (index) => _ShortcutsContainer(
            shortcuts: BrowserHomeConstants.shortcuts[index],
          ),
        ),
      ],
    );
  }
}

class _ShortcutsContainer extends StatelessWidget {
  const _ShortcutsContainer({required this.shortcuts});

  final BrowserShortcut shortcuts;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppCard(
            borderRadius: AppRadius.md,
            padding: EdgeInsetsGeometry.all(AppSpacing.md),
            border: BoxBorder.all(
              width: 1,
              color: AppColorScheme.outlineVariant,
            ),
            child: Icon(
              shortcuts.icon,
              size: AppSizes.iconMedium,
              color: AppColorScheme.onSurface,
            ),
          ),
          SizedBox(
            height: AppSpacing.md,
          ),
          Text(
            shortcuts.name,
            style: AppTypography.label.copyWith(
              color: AppColorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
