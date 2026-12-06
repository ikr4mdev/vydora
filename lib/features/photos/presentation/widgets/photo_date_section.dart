import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_typography.dart';

class PhotoDateSection extends StatelessWidget {
  const PhotoDateSection({
    super.key,
    required this.title,
    required this.itemCount,
  });

  final String title;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            title,
            style: AppTypography.headingSmall,
          ),
        ),
        Flexible(
          child: Text(
            '$itemCount ${itemCount == 1 ? 'item' : 'items'}',
            style: AppTypography.secondary.copyWith(
              color: AppColorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
