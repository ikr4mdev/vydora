import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';

class AppDivider extends StatelessWidget {
  const AppDivider({
    super.key,
    this.color = AppColorScheme.outlineVariant,
    this.thickness = 1,
    this.indent = 0,
    this.endIndent = 0,
  });

  final Color color;
  final double thickness;
  final double indent;
  final double endIndent;

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: color,
      thickness: thickness,
      indent: indent,
      endIndent: endIndent,
    );
  }
}
