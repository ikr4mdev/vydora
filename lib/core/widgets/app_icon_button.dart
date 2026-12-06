import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = AppSizes.iconMedium,
    this.buttonSize = AppSizes.minimumTouchTarget,
    this.backgroundColor,
    this.foregroundColor,
    this.tooltip,
    this.circle = true,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final double size;
  final double buttonSize;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final String? tooltip;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon),
      iconSize: size,

      style: IconButton.styleFrom(
        foregroundColor: foregroundColor ?? AppColorScheme.onSurface,
        backgroundColor: backgroundColor,
        disabledBackgroundColor: backgroundColor?.withValues(alpha: 0.12),

        fixedSize: Size.square(buttonSize),

        padding: EdgeInsets.zero,
        shape: circle
            ? CircleBorder()
            : RoundedRectangleBorder(borderRadius: AppRadius.sm),
      ),
    );
  }
}
