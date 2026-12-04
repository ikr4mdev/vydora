import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_type.dart';
import 'package:vydora/features/onboarding/presentation/cubit/biometric/biometric_state.dart';

class BiometricScanner extends StatelessWidget {
  const BiometricScanner({
    required this.status,
    this.enrolledBiometrics = const <BiometricType>[],
    super.key,
  });

  final BiometricAvailabilityStatus status;
  final List<BiometricType> enrolledBiometrics;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 176,
          height: 176,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColorScheme.actionAccent.withValues(alpha: 0.45),
              width: 1.5,
            ),
            color: AppColorScheme.actionAccent.withValues(alpha: 0.05),
          ),
          child: Center(
            child: Container(
              width: 144,
              height: 144,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColorScheme.surfaceContainerHigh,
                border: Border.all(
                  color: AppColorScheme.actionAccent.withValues(alpha: 0.3),
                ),
              ),
              child: Center(
                child: Container(
                  width: 112,
                  height: 112,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColorScheme.surfaceContainer,
                  ),
                  child: ExcludeSemantics(
                    child: Icon(
                      Icons.fingerprint,
                      size: 64,
                      color: AppColorScheme.actionAccent,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: AppColorScheme.surfaceContainerHigh,
            borderRadius: AppRadius.full,
            border: Border.all(
              color: AppColorScheme.outlineVariant,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: AppSizes.iconSmall,
                color: AppColorScheme.tertiary,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                'BIOMETRIC SECURITY',
                style: AppTypography.label.copyWith(
                  color: AppColorScheme.onSurfaceVariant,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _StatusMessage(
          status: status,
          enrolledBiometrics: enrolledBiometrics,
        ),
      ],
    );
  }
}

class _StatusMessage extends StatelessWidget {
  const _StatusMessage({
    required this.status,
    required this.enrolledBiometrics,
  });

  final BiometricAvailabilityStatus status;
  final List<BiometricType> enrolledBiometrics;

  @override
  Widget build(BuildContext context) {
    final (icon, color, message) = _resolve();

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: AppSizes.iconSmall, color: color),
          const SizedBox(width: AppSpacing.xs),
          Flexible(
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: AppTypography.secondary.copyWith(
                color: AppColorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  (IconData, Color, String) _resolve() {
    switch (status) {
      case BiometricAvailabilityStatus.checking:
        return (
          Icons.hourglass_empty,
          AppColorScheme.onSurfaceVariant,
          'Checking biometric availability…',
        );

      case BiometricAvailabilityStatus.available:
        final enrolled = _enrolledLabel();
        return (
          Icons.check_circle_outline,
          AppColorScheme.tertiary,
          enrolled == null
              ? 'Biometric authentication is available.'
              : 'Biometric authentication is available.\n$enrolled enrolled.',
        );

      case BiometricAvailabilityStatus.unavailable:
        return (
          Icons.error_outline,
          AppColorScheme.error,
          'Biometric authentication is unavailable on this device.',
        );
      case BiometricAvailabilityStatus.initial:
        return (
          Icons.info_outline,
          AppColorScheme.onSurfaceVariant,
          'Preparing biometric setup…',
        );
    }
  }

  String? _enrolledLabel() {
    if (enrolledBiometrics.isEmpty) return null;

    final names = enrolledBiometrics.map(_label).toList(growable: false);
    return _joinWithAnd(names);
  }

  String _label(BiometricType type) {
    switch (type) {
      case BiometricType.fingerprint:
        return 'Fingerprint';
      case BiometricType.face:
        return 'Face';
      case BiometricType.iris:
        return 'Iris';
      case BiometricType.other:
        return 'Other';
    }
  }

  String _joinWithAnd(List<String> items) {
    if (items.length == 1) return items.first;
    if (items.length == 2) return '${items[0]} and ${items[1]}';
    return '${items.sublist(0, items.length - 1).join(', ')}, and ${items.last}';
  }
}
