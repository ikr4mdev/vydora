import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_auth_result.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_availability.dart';

abstract class BiometricRepository {
  Future<BiometricAvailability> checkAvailability();
  Future<BiometricAuthResult> authenticateWithBiometrics();
  Future<void> cancelAuthentication();
}
