// ignore_for_file: prefer_initializing_formals

import 'package:vydora/core/usecases/use_case.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_auth_result.dart';
import 'package:vydora/features/onboarding/domain/repositories/biometric/biometric_repository.dart';

class AuthenticateWithBiometricsUseCase
    extends UseCaseWithoutParameters<BiometricAuthResult> {
  AuthenticateWithBiometricsUseCase({
    required BiometricRepository biometricRepository,
  }) : _biometricRepository = biometricRepository;

  final BiometricRepository _biometricRepository;

  @override
  Future<BiometricAuthResult> call() =>
      _biometricRepository.authenticateWithBiometrics();
}
