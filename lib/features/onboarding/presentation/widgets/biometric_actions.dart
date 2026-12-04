import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_button.dart';
import 'package:vydora/features/onboarding/presentation/cubit/biometric/biometric_state.dart';

class BiometricActions extends StatelessWidget {
  const BiometricActions({
    super.key,
    this.onEnable,
    this.onSkip,
    required this.status,
    required this.isAuthenticating,
  });

  final BiometricAvailabilityStatus status;
  final bool isAuthenticating;

  final VoidCallback? onEnable;
  final VoidCallback? onSkip;

  bool get _isChecking => status == BiometricAvailabilityStatus.checking;
  bool get _isAvailable => status == BiometricAvailabilityStatus.available;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppButton(
          label: 'Enable Biometric Unlock',
          trailingIcon: Icons.fingerprint,
          onPressed: !_isAvailable || isAuthenticating ? null : onEnable,
          isLoading: _isChecking || isAuthenticating,
        ),
        const SizedBox(height: AppSpacing.sm),
        TextButton(
          onPressed: onSkip,
          style: TextButton.styleFrom(
            foregroundColor: AppColorScheme.onSurfaceVariant,
            minimumSize: const Size(double.infinity, 48),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
          ),
          child: Text(
            'Maybe Later',
            style: AppTypography.button.copyWith(
              color: AppColorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
