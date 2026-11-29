import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_icon_button.dart';

class CreatePinHeader extends StatelessWidget implements PreferredSizeWidget {
  const CreatePinHeader({
    super.key,
    required this.backButton,
    this.title = 'Create PIN',
  });

  final VoidCallback backButton;
  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppBar(
      actionsPadding: const EdgeInsets.only(right: AppSpacing.md),
      toolbarHeight: 60,
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 3,
      scrolledUnderElevation: 3,
      shadowColor: Colors.black.withValues(alpha: 0.35),
      title: Text(
        title,
        style: AppTypography.headingMedium,
      ),
      centerTitle: true,
      leading: AppIconButton(
        buttonSize: AppSizes.iconXLarge,
        size: AppSizes.iconXLarge,
        icon: Icons.navigate_before,
        onPressed: backButton,
      ),
      actions: [
        CircleAvatar(
          backgroundColor: colorScheme.primary,
          radius: AppSizes.iconMedium,
        ),
      ],
    );
  }
}
