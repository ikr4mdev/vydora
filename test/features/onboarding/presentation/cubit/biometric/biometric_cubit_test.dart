import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_availability.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_auth_result.dart';
import 'package:vydora/features/onboarding/domain/entities/biometric/biometric_type.dart';
import 'package:vydora/features/onboarding/domain/usecases/authenticate_with_biometrics.dart';
import 'package:vydora/features/onboarding/domain/usecases/cancel_biometric_authentication.dart';
import 'package:vydora/features/onboarding/domain/usecases/check_biometric_availability.dart';
import 'package:vydora/features/onboarding/presentation/cubit/biometric/biometric_cubit.dart';
import 'package:vydora/features/onboarding/presentation/cubit/biometric/biometric_state.dart';

class MockCheckBiometricAvailabilityUseCase extends Mock
    implements CheckBiometricAvailabilityUseCase {}

class MockAuthenticateWithBiometricsUseCase extends Mock
    implements AuthenticateWithBiometricsUseCase {}

class MockCancelBiometricAuthenticationUseCase extends Mock
    implements CancelBiometricAuthenticationUseCase {}

void main() {
  late MockCheckBiometricAvailabilityUseCase checkAvailabilityUseCase;
  late MockAuthenticateWithBiometricsUseCase authenticateWithBiometricsUseCase;
  late MockCancelBiometricAuthenticationUseCase cancelAuthenticationUseCase;
  late BiometricCubit cubit;

  setUp(() {
    checkAvailabilityUseCase = MockCheckBiometricAvailabilityUseCase();
    authenticateWithBiometricsUseCase = MockAuthenticateWithBiometricsUseCase();
    cancelAuthenticationUseCase = MockCancelBiometricAuthenticationUseCase();

    cubit = BiometricCubit(
      checkAvailability: checkAvailabilityUseCase,
      authenticateWithBiometrics: authenticateWithBiometricsUseCase,
      cancelBiometricAuthentication: cancelAuthenticationUseCase,
    );
  });

  tearDown(() async {
    await cubit.close();
  });

  Future<void> makeBiometricsAvailable() async {
    when(() => checkAvailabilityUseCase()).thenAnswer(
      (_) async => const BiometricAvailability(
        isAvailable: true,
        enrolledBiometrics: [BiometricType.fingerprint],
      ),
    );

    await cubit.checkAvailability();
  }

  void mockAuthenticationResult(
    BiometricAuthOutcome outcome, {
    String? errorCode,
  }) {
    when(() => authenticateWithBiometricsUseCase()).thenAnswer(
      (_) async => BiometricAuthResult(
        outcome: outcome,
        errorCode: errorCode,
      ),
    );
  }

  group('initial state', () {
    test('starts with initial availability and idle authentication', () {
      expect(cubit.state.availability, BiometricAvailabilityStatus.initial);
      expect(cubit.state.authStatus, BiometricAuthStatus.idle);
      expect(cubit.state.enrolledBiometrics, isEmpty);
      expect(cubit.state.isAvailable, isFalse);
      expect(cubit.state.isAuthenticating, isFalse);
    });
  });

  group('checkAvailability', () {
    test('emits available when biometrics are available', () async {
      when(() => checkAvailabilityUseCase()).thenAnswer(
        (_) async => const BiometricAvailability(
          isAvailable: true,
          enrolledBiometrics: [BiometricType.fingerprint],
        ),
      );

      await cubit.checkAvailability();

      expect(cubit.state.availability, BiometricAvailabilityStatus.available);
      expect(
        cubit.state.enrolledBiometrics,
        contains(BiometricType.fingerprint),
      );
      expect(cubit.state.isAvailable, isTrue);
      expect(cubit.state.errorCode, isNull);

      verify(() => checkAvailabilityUseCase()).called(1);
    });

    test('emits unavailable when biometrics are not available', () async {
      when(() => checkAvailabilityUseCase()).thenAnswer(
        (_) async => const BiometricAvailability(
          isAvailable: false,
          enrolledBiometrics: [],
          errorCode: 'no_biometrics_enrolled',
        ),
      );

      await cubit.checkAvailability();

      expect(
        cubit.state.availability,
        BiometricAvailabilityStatus.unavailable,
      );
      expect(cubit.state.enrolledBiometrics, isEmpty);
      expect(cubit.state.isAvailable, isFalse);
      expect(cubit.state.errorCode, 'no_biometrics_enrolled');

      verify(() => checkAvailabilityUseCase()).called(1);
    });

    test('handles unexpected exceptions', () async {
      when(() => checkAvailabilityUseCase()).thenThrow(
        Exception('Something went wrong'),
      );

      await cubit.checkAvailability();

      expect(
        cubit.state.availability,
        BiometricAvailabilityStatus.unavailable,
      );
      expect(cubit.state.errorCode, 'availability_check_failed');
      expect(cubit.state.isAvailable, isFalse);

      verify(() => checkAvailabilityUseCase()).called(1);
    });
  });

  group('authenticate', () {
    test('emits authenticating then success', () async {
      await makeBiometricsAvailable();
      mockAuthenticationResult(BiometricAuthOutcome.success);

      final streamExpectation = expectLater(
        cubit.stream,
        emitsInOrder([
          isA<BiometricState>().having(
            (state) => state.authStatus,
            'authStatus',
            BiometricAuthStatus.authenticating,
          ),
          isA<BiometricState>()
              .having(
                (state) => state.authStatus,
                'authStatus',
                BiometricAuthStatus.success,
              )
              .having((state) => state.errorCode, 'errorCode', isNull),
        ]),
      );

      await cubit.authenticate();
      await streamExpectation;

      expect(cubit.state.authStatus, BiometricAuthStatus.success);
      expect(cubit.state.isAuthenticating, isFalse);

      verify(() => authenticateWithBiometricsUseCase()).called(1);
    });

    test('handles authentication failure', () async {
      await makeBiometricsAvailable();
      mockAuthenticationResult(
        BiometricAuthOutcome.failure,
        errorCode: 'authentication_failed',
      );

      await cubit.authenticate();

      expect(cubit.state.authStatus, BiometricAuthStatus.failure);
      expect(cubit.state.errorCode, 'authentication_failed');
      expect(cubit.state.isAuthenticating, isFalse);

      verify(() => authenticateWithBiometricsUseCase()).called(1);
    });

    test('handles cancelled authentication', () async {
      await makeBiometricsAvailable();
      mockAuthenticationResult(
        BiometricAuthOutcome.cancelled,
        errorCode: 'user_canceled',
      );

      await cubit.authenticate();

      expect(cubit.state.authStatus, BiometricAuthStatus.cancelled);
      expect(cubit.state.errorCode, 'user_canceled');
      expect(cubit.state.isAuthenticating, isFalse);

      verify(() => authenticateWithBiometricsUseCase()).called(1);
    });

    test('handles locked out authentication', () async {
      await makeBiometricsAvailable();
      mockAuthenticationResult(
        BiometricAuthOutcome.lockedOut,
        errorCode: 'biometric_lockout',
      );

      await cubit.authenticate();

      expect(cubit.state.authStatus, BiometricAuthStatus.lockedOut);
      expect(cubit.state.errorCode, 'biometric_lockout');
      expect(cubit.state.isAuthenticating, isFalse);

      verify(() => authenticateWithBiometricsUseCase()).called(1);
    });

    test('handles unavailable authentication', () async {
      await makeBiometricsAvailable();
      mockAuthenticationResult(
        BiometricAuthOutcome.unavailable,
        errorCode: 'biometric_unavailable',
      );

      await cubit.authenticate();

      expect(cubit.state.authStatus, BiometricAuthStatus.unavailable);
      expect(
        cubit.state.availability,
        BiometricAvailabilityStatus.unavailable,
      );
      expect(cubit.state.isAvailable, isFalse);
      expect(cubit.state.errorCode, 'biometric_unavailable');
      expect(cubit.state.enrolledBiometrics, isEmpty);

      verify(() => authenticateWithBiometricsUseCase()).called(1);
    });

    test('handles authentication error', () async {
      await makeBiometricsAvailable();
      mockAuthenticationResult(
        BiometricAuthOutcome.error,
        errorCode: 'platform_error',
      );

      await cubit.authenticate();

      expect(cubit.state.authStatus, BiometricAuthStatus.error);
      expect(cubit.state.errorCode, 'platform_error');
      expect(cubit.state.isAuthenticating, isFalse);

      verify(() => authenticateWithBiometricsUseCase()).called(1);
    });

    test('handles unexpected authentication exceptions', () async {
      await makeBiometricsAvailable();

      when(() => authenticateWithBiometricsUseCase()).thenThrow(
        Exception('Unexpected authentication error'),
      );

      await cubit.authenticate();

      expect(cubit.state.authStatus, BiometricAuthStatus.error);
      expect(cubit.state.errorCode, 'authentication_failed');
      expect(cubit.state.isAuthenticating, isFalse);

      verify(() => authenticateWithBiometricsUseCase()).called(1);
    });

    test(
      'does not emit state when Cubit is closed during authentication',
      () async {
        await makeBiometricsAvailable();

        final completer = Completer<BiometricAuthResult>();

        when(() => authenticateWithBiometricsUseCase()).thenAnswer(
          (_) => completer.future,
        );

        var emissionCount = 0;
        final subscription = cubit.stream.listen((_) {
          emissionCount++;
        });

        final authentication = cubit.authenticate();

        expect(cubit.state.authStatus, BiometricAuthStatus.authenticating);

        await cubit.close();

        completer.complete(
          const BiometricAuthResult(
            outcome: BiometricAuthOutcome.success,
          ),
        );

        await authentication;

        expect(emissionCount, 1);

        await subscription.cancel();
      },
    );
  });

  group('authentication guards', () {
    test('does not authenticate when biometrics are unavailable', () async {
      await cubit.authenticate();

      expect(cubit.state.authStatus, BiometricAuthStatus.idle);

      verifyNever(() => authenticateWithBiometricsUseCase());
    });

    test('prevents duplicate authentication requests', () async {
      await makeBiometricsAvailable();

      final completer = Completer<BiometricAuthResult>();

      when(() => authenticateWithBiometricsUseCase()).thenAnswer(
        (_) => completer.future,
      );

      final firstRequest = cubit.authenticate();

      expect(cubit.state.authStatus, BiometricAuthStatus.authenticating);

      await cubit.authenticate();

      verify(() => authenticateWithBiometricsUseCase()).called(1);

      completer.complete(
        const BiometricAuthResult(
          outcome: BiometricAuthOutcome.success,
        ),
      );

      await firstRequest;

      expect(cubit.state.authStatus, BiometricAuthStatus.success);
    });
  });

  group('cancelAuthentication', () {
    test('does not cancel when authentication is not running', () async {
      await cubit.cancelAuthentication();

      verifyNever(() => cancelAuthenticationUseCase());
    });

    test('calls cancellation use case while authenticating', () async {
      await makeBiometricsAvailable();

      final completer = Completer<BiometricAuthResult>();

      when(() => authenticateWithBiometricsUseCase()).thenAnswer(
        (_) => completer.future,
      );

      final authentication = cubit.authenticate();

      expect(cubit.state.isAuthenticating, isTrue);

      when(() => cancelAuthenticationUseCase()).thenAnswer((_) async {});

      await cubit.cancelAuthentication();

      verify(() => cancelAuthenticationUseCase()).called(1);

      completer.complete(
        const BiometricAuthResult(
          outcome: BiometricAuthOutcome.cancelled,
        ),
      );

      await authentication;

      expect(cubit.state.authStatus, BiometricAuthStatus.cancelled);
    });

    test('preserves authentication status when cancellation throws', () async {
      await makeBiometricsAvailable();

      final completer = Completer<BiometricAuthResult>();

      when(() => authenticateWithBiometricsUseCase()).thenAnswer(
        (_) => completer.future,
      );

      final authentication = cubit.authenticate();

      when(() => cancelAuthenticationUseCase()).thenThrow(
        Exception('Cancellation failed'),
      );

      await cubit.cancelAuthentication();

      expect(cubit.state.authStatus, BiometricAuthStatus.authenticating);
      expect(cubit.state.errorCode, 'cancellation_failed');

      completer.complete(
        const BiometricAuthResult(
          outcome: BiometricAuthOutcome.cancelled,
        ),
      );

      await authentication;
    });
  });
}
