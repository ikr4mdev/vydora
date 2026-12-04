import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/core/widgets/app_button.dart';
import 'package:vydora/features/onboarding/presentation/constants/welcome_constants.dart';

class WelcomeActions extends StatelessWidget {
  const WelcomeActions({
    super.key,
    required this.onGetStarted,
  });

  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: AppButton(
        label: WelcomeConstants.getStarted,
        trailingIcon: Icons.arrow_right_alt,
        onPressed: onGetStarted,
      ),
    );
  }
}
