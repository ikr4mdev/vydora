import 'package:local_auth/local_auth.dart' as local_auth;
import 'package:vydora/features/onboarding/data/services/biometric/biometric_service.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_auth_result.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_availability.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_type.dart'
    as domain;
import 'package:vydora/features/onboarding/domain/repositories/biometric/biometric_repository.dart';

class BiometricRepositoryImpl implements BiometricRepository {
  final BiometricService _biometricService;

  BiometricRepositoryImpl({
    required this._biometricService,
  });

  @override
  Future<BiometricAuthResult> authenticateWithBiometrics() async {
    try {
      final bool success = await _biometricService.authenticate(
        localizedReason: 'Authenticate to unlock your VYDORA vault',
        biometricOnly: true,
        sensitiveTransaction: true,
        persistAcrossBackgrounding: true,
      );

      return BiometricAuthResult(
        outcome: success
            ? BiometricAuthOutcome.success
            : BiometricAuthOutcome.failure,
        errorCode: success ? null : 'biometric_authentication_failed',
      );
    } on local_auth.LocalAuthException catch (e) {
      switch (e.code) {
        case local_auth.LocalAuthExceptionCode.noBiometricHardware:
        case local_auth.LocalAuthExceptionCode.noBiometricsEnrolled:
        case local_auth.LocalAuthExceptionCode.noCredentialsSet:
          return BiometricAuthResult(
            outcome: BiometricAuthOutcome.unavailable,
            errorCode: e.code.name,
          );

        case local_auth.LocalAuthExceptionCode.userCanceled:
        case local_auth.LocalAuthExceptionCode.systemCanceled:
        case local_auth.LocalAuthExceptionCode.timeout:
        case local_auth.LocalAuthExceptionCode.userRequestedFallback:
          return BiometricAuthResult(
            outcome: BiometricAuthOutcome.cancelled,
            errorCode: e.code.name,
          );

        case local_auth.LocalAuthExceptionCode.temporaryLockout:
        case local_auth.LocalAuthExceptionCode.biometricLockout:
          return BiometricAuthResult(
            outcome: BiometricAuthOutcome.lockedOut,
            errorCode: e.code.name,
          );

        default:
          return BiometricAuthResult(
            outcome: BiometricAuthOutcome.error,
            errorCode: e.code.name,
          );
      }
    } catch (e) {
      return BiometricAuthResult(
        outcome: BiometricAuthOutcome.error,
        errorCode: 'unexpected_error',
      );
    }
  }

  @override
  Future<void> cancelAuthentication() {
    return _biometricService.cancelAuthentication();
  }

  @override
  Future<BiometricAvailability> checkAvailability() async {
    try {
      if (!await _biometricService.isDeviceSupported()) {
        return const BiometricAvailability(
          isAvailable: false,
          errorCode: 'device_not_supported',
        );
      }

      if (!await _biometricService.canCheckBiometrics()) {
        return const BiometricAvailability(
          isAvailable: false,
          errorCode: 'biometric_not_available',
        );
      }

      final enrolledBiometrics =
          (await _biometricService.getAvailableBiometrics()).map((type) {
            return switch (type) {
              local_auth.BiometricType.face => domain.BiometricType.face,
              local_auth.BiometricType.fingerprint =>
                domain.BiometricType.fingerprint,
              local_auth.BiometricType.iris => domain.BiometricType.iris,
              local_auth.BiometricType.strong ||
              local_auth.BiometricType.weak => domain.BiometricType.other,
            };
          }).toList();

      if (enrolledBiometrics.isEmpty) {
        return const BiometricAvailability(
          isAvailable: false,
          errorCode: 'no_biometrics_enrolled',
        );
      }

      return BiometricAvailability(
        isAvailable: true,
        enrolledBiometrics: enrolledBiometrics,
      );
    } on local_auth.LocalAuthException catch (e) {
      return BiometricAvailability(
        isAvailable: false,
        errorCode: e.code.name,
      );
    } catch (_) {
      return const BiometricAvailability(
        isAvailable: false,
        errorCode: 'availability_check_failed',
      );
    }
  }
}
