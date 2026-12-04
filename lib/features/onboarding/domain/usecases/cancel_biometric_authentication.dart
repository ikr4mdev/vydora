// ignore_for_file: prefer_initializing_formals

import 'package:vydora/core/usecases/use_case.dart';
import 'package:vydora/features/onboarding/domain/repositories/biometric/biometric_repository.dart';

class CancelBiometricAuthenticationUseCase
    extends UseCaseWithoutParameters<void> {
  CancelBiometricAuthenticationUseCase({
    required BiometricRepository biometricRepository,
  }) : _biometricRepository = biometricRepository;

  final BiometricRepository _biometricRepository;

  @override
  Future<void> call() => _biometricRepository.cancelAuthentication();
}
