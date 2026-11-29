import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_cubit.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_state.dart';

class CreatePinIntro extends StatelessWidget {
  const CreatePinIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PinCubit, PinState>(
      buildWhen: (previous, current) => previous.step != current.step,
      builder: (context, state) {
        final (title, description) = switch (state.step) {
          PinSetupStep.create => (
            'Create your PIN',
            "Create a 6-digit PIN to protect access to your private vault. "
                "You'll use it to unlock your VYDORA space.",
          ),
          PinSetupStep.confirm => (
            'Confirm your PIN',
            'Re-enter your 6-digit PIN to make sure you entered it correctly.',
          ),
          PinSetupStep.biometric => (
            'PIN confirmed',
            'Your PIN has been confirmed successfully. '
                'You can now continue with biometric setup.',
          ),
        };

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTypography.headingLarge.copyWith(
                color: AppColorScheme.onSurface,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              description,
              style: AppTypography.body.copyWith(
                color: AppColorScheme.onSurfaceVariant,
              ),
            ),
          ],
        );
      },
    );
  }
}
