import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_type.dart';

class BiometricAvailability {
  final bool isAvailable;
  final List<BiometricType> enrolledBiometrics;
  final String? errorCode;

  const BiometricAvailability({
    required this.isAvailable,
    this.enrolledBiometrics = const <BiometricType>[],
    this.errorCode,
  });
}
