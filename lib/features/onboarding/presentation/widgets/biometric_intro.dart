import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

class BiometricIntro extends StatelessWidget {
  const BiometricIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Enable Biometric Unlock',
          textAlign: TextAlign.center,
          style: AppTypography.headingLarge.copyWith(
            color: AppColorScheme.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Unlock your VYDORA vault instantly with Face ID or fingerprint, '
          'without typing your master PIN.',
          textAlign: TextAlign.center,
          style: AppTypography.body.copyWith(
            color: AppColorScheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
