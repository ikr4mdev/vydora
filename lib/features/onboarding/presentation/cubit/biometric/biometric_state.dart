import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_type.dart';

enum BiometricAvailabilityStatus {
  initial,
  checking,
  available,
  unavailable,
}

enum BiometricAuthStatus {
  idle,
  authenticating,
  success,
  failure,
  cancelled,
  lockedOut,
  error,
  unavailable,
}

class BiometricState {
  final BiometricAvailabilityStatus availability;
  final BiometricAuthStatus authStatus;
  final List<BiometricType> enrolledBiometrics;
  final String? errorCode;

  BiometricState({
    this.availability = BiometricAvailabilityStatus.initial,
    this.authStatus = BiometricAuthStatus.idle,
    List<BiometricType> enrolledBiometrics = const [],
    this.errorCode,
  }) : enrolledBiometrics = List<BiometricType>.unmodifiable(
         enrolledBiometrics,
       );

  bool get isAvailable => availability == BiometricAvailabilityStatus.available;
  bool get isAuthenticating => authStatus == BiometricAuthStatus.authenticating;
  bool get hasEnrolledBiometrics => enrolledBiometrics.isNotEmpty;

  BiometricState copyWith({
    BiometricAvailabilityStatus? availability,
    BiometricAuthStatus? authStatus,
    List<BiometricType>? enrolledBiometrics,
    String? errorCode,
    bool clearErrorCode = false,
  }) {
    return BiometricState(
      availability: availability ?? this.availability,
      authStatus: authStatus ?? this.authStatus,
      enrolledBiometrics: enrolledBiometrics ?? this.enrolledBiometrics,
      errorCode: clearErrorCode ? null : errorCode ?? this.errorCode,
    );
  }
}
