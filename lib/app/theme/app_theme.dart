import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_dark_theme.dart';

abstract final class AppTheme {
  const AppTheme._();

  static ThemeData get dark => AppDarkTheme.theme;
}
