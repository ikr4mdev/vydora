import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/config/app_constants.dart';
import 'package:vydora/app/theme/app_theme.dart';
import 'package:vydora/features/onboarding/presentation/screens/welcome_screen.dart';

class VydoraApp extends StatelessWidget {
  const VydoraApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: const WelcomeScreen(),
    );
  }
}
