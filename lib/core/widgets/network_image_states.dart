import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';

class NetworkImagePlaceholder extends StatelessWidget {
  const NetworkImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColorScheme.surfaceContainer,
      child: Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              AppColorScheme.actionAccent.withValues(alpha: 0.6),
            ),
          ),
        ),
      ),
    );
  }
}

class NetworkImageFallback extends StatelessWidget {
  const NetworkImageFallback({
    super.key,
    this.icon = Icons.broken_image_outlined,
    this.color = AppColorScheme.surfaceContainer,
    this.iconSize = AppSizes.iconLarge,
  });

  final IconData? icon;
  final double? iconSize;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      child: Center(
        child: Icon(
          icon,
          size: iconSize,
          color: AppColorScheme.error,
        ),
      ),
    );
  }
}
