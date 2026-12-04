// ignore_for_file: prefer_initializing_formals
import 'package:vydora/core/usecases/use_case.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_availability.dart';
import 'package:vydora/features/onboarding/domain/repositories/biometric/biometric_repository.dart';

class CheckBiometricAvailabilityUseCase
    extends UseCaseWithoutParameters<BiometricAvailability> {
  CheckBiometricAvailabilityUseCase({
    required BiometricRepository biometricRepository,
  }) : _biometricRepository = biometricRepository;

  final BiometricRepository _biometricRepository;

  @override
  Future<BiometricAvailability> call() =>
      _biometricRepository.checkAvailability();
}
