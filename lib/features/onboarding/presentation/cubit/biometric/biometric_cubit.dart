import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_auth_result.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_type.dart';
import 'package:vydora/features/onboarding/domain/usecases/authenticate_with_biometrics.dart';
import 'package:vydora/features/onboarding/domain/usecases/cancel_biometric_authentication.dart';
import 'package:vydora/features/onboarding/domain/usecases/check_biometric_availability.dart';
import 'package:vydora/features/onboarding/presentation/cubit/biometric/biometric_state.dart';

class BiometricCubit extends Cubit<BiometricState> {
  final CheckBiometricAvailabilityUseCase _checkAvailability;
  final AuthenticateWithBiometricsUseCase _authenticateWithBiometrics;
  final CancelBiometricAuthenticationUseCase _cancelBiometricAuthentication;

  BiometricCubit({
    required this._checkAvailability,
    required this._authenticateWithBiometrics,
    required this._cancelBiometricAuthentication,
  }) : super(BiometricState());

  Future<void> checkAvailability() async {
    emit(
      state.copyWith(
        availability: BiometricAvailabilityStatus.checking,
        clearErrorCode: true,
      ),
    );

    try {
      final result = await _checkAvailability();

      if (isClosed) return;

      emit(
        state.copyWith(
          availability: result.isAvailable
              ? BiometricAvailabilityStatus.available
              : BiometricAvailabilityStatus.unavailable,
          clearErrorCode: result.isAvailable,
          enrolledBiometrics: result.enrolledBiometrics,
          errorCode: result.errorCode,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          availability: BiometricAvailabilityStatus.unavailable,
          errorCode: 'availability_check_failed',
        ),
      );
    }
  }

  Future<void> authenticate() async {
    if (state.isAuthenticating) return;
    if (!state.isAvailable) return;

    emit(
      state.copyWith(
        authStatus: BiometricAuthStatus.authenticating,
        clearErrorCode: true,
      ),
    );

    try {
      final result = await _authenticateWithBiometrics();

      if (isClosed) return;

      final status = _mapOutcome(result);

      emit(
        state.copyWith(
          authStatus: status,
          availability: result.outcome == BiometricAuthOutcome.unavailable
              ? BiometricAvailabilityStatus.unavailable
              : state.availability,
          enrolledBiometrics: result.outcome == BiometricAuthOutcome.unavailable
              ? const <BiometricType>[]
              : null,
          clearErrorCode: result.errorCode == null,
          errorCode: result.errorCode,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          authStatus: BiometricAuthStatus.error,
          errorCode: 'authentication_failed',
        ),
      );
    }
  }

  Future<void> cancelAuthentication() async {
    if (!state.isAuthenticating) return;

    try {
      await _cancelBiometricAuthentication();
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          errorCode: 'cancellation_failed',
        ),
      );
    }
  }

  BiometricAuthStatus _mapOutcome(BiometricAuthResult result) {
    switch (result.outcome) {
      case BiometricAuthOutcome.success:
        return BiometricAuthStatus.success;
      case BiometricAuthOutcome.failure:
        return BiometricAuthStatus.failure;
      case BiometricAuthOutcome.cancelled:
        return BiometricAuthStatus.cancelled;
      case BiometricAuthOutcome.unavailable:
        return BiometricAuthStatus.unavailable;
      case BiometricAuthOutcome.lockedOut:
        return BiometricAuthStatus.lockedOut;
      case BiometricAuthOutcome.error:
        return BiometricAuthStatus.error;
    }
  }
}
