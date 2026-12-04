import 'package:material_ui/material_ui.dart';

abstract final class AppSpacing {
  const AppSpacing._();

  // Spacing scale
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  static const EdgeInsets screenPadding = EdgeInsets.all(xxl);
  static const EdgeInsets screenHorizontalPadding = EdgeInsets.symmetric(
    horizontal: xl,
  );
  static const EdgeInsets cardPadding = EdgeInsets.all(lg);
  static const EdgeInsets pillPadding = EdgeInsets.all(sm);
}
