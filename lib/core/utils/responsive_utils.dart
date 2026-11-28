import 'package:material_ui/material_ui.dart';

class AppBreakpoints {
  const AppBreakpoints._();

  static double screenWidth(BuildContext context) {
    return MediaQuery.sizeOf(context).width;
  }

  static bool isCompact(BuildContext context) {
    return screenWidth(context) < 360;
  }

  static bool isStandard(BuildContext context) {
    final width = screenWidth(context);
    return width >= 360 && width < 600;
  }

  static bool isExpanded(BuildContext context) {
    return screenWidth(context) >= 600;
  }
}
