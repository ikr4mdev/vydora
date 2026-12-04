enum BiometricAuthOutcome {
  success,
  failure,
  cancelled,
  unavailable,
  error,
  lockedOut,
}

class BiometricAuthResult {
  final BiometricAuthOutcome outcome;
  final String? errorCode;

  const BiometricAuthResult({required this.outcome, this.errorCode});
}
