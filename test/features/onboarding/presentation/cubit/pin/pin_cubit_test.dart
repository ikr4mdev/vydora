import 'package:flutter_test/flutter_test.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_cubit.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_state.dart';

void main() {
  group('PinCubit', () {
    late PinCubit pinCubit;

    setUp(() {
      pinCubit = PinCubit();
    });

    tearDown(() async {
      await pinCubit.close();
    });

    test('initial state starts with an empty PIN and create step', () {
      expect(pinCubit.state.pin, isEmpty);
      expect(pinCubit.state.step, PinSetupStep.create);
      expect(pinCubit.state.hasError, isFalse);
    });

    test('addDigit adds a digit to the PIN', () {
      pinCubit.addDigit('1');
      pinCubit.addDigit('2');
      pinCubit.addDigit('3');

      expect(pinCubit.state.pin, '123');
      expect(pinCubit.state.step, PinSetupStep.create);
    });

    test('addDigit rejects invalid input', () {
      pinCubit.addDigit('a');
      pinCubit.addDigit('12');
      pinCubit.addDigit('-');
      pinCubit.addDigit('١');

      expect(pinCubit.state.pin, isEmpty);
    });

    test('six digits automatically transition to confirmation', () {
      for (var i = 0; i < 6; i++) {
        pinCubit.addDigit('1');
      }

      expect(pinCubit.state.step, PinSetupStep.confirm);
      expect(pinCubit.state.pin, isEmpty);

      pinCubit.addDigit('2');

      expect(pinCubit.state.pin, '2');
      expect(pinCubit.state.step, PinSetupStep.confirm);
    });

    test('matching confirmation transitions to biometric', () {
      for (var i = 0; i < 6; i++) {
        pinCubit.addDigit('1');
      }

      for (var i = 0; i < 6; i++) {
        pinCubit.addDigit('1');
      }

      expect(pinCubit.state.step, PinSetupStep.biometric);
      expect(pinCubit.state.pin, isEmpty);
      expect(pinCubit.state.hasError, isFalse);
    });

    test('mismatching confirmation resets PIN and sets error', () {
      for (var i = 0; i < 6; i++) {
        pinCubit.addDigit('1');
      }

      for (var i = 0; i < 6; i++) {
        pinCubit.addDigit('2');
      }

      expect(pinCubit.state.step, PinSetupStep.confirm);
      expect(pinCubit.state.pin, isEmpty);
      expect(pinCubit.state.hasError, isTrue);
    });

    test('user can retry after a mismatching confirmation', () {
      for (var i = 0; i < 6; i++) {
        pinCubit.addDigit('1');
      }

      for (var i = 0; i < 6; i++) {
        pinCubit.addDigit('2');
      }

      for (var i = 0; i < 6; i++) {
        pinCubit.addDigit('1');
      }

      expect(pinCubit.state.step, PinSetupStep.biometric);
      expect(pinCubit.state.hasError, isFalse);
    });

    test('removeDigit removes the last digit', () {
      pinCubit.addDigit('1');
      pinCubit.addDigit('2');
      pinCubit.addDigit('3');

      pinCubit.removeDigit();

      expect(pinCubit.state.pin, '12');
    });

    test('removeDigit does nothing when PIN is empty', () {
      pinCubit.removeDigit();

      expect(pinCubit.state.pin, isEmpty);
    });

    test('clearPin resets the current PIN without changing the step', () {
      pinCubit.addDigit('1');
      pinCubit.addDigit('2');
      pinCubit.addDigit('3');

      pinCubit.clearPin();

      expect(pinCubit.state.pin, isEmpty);
      expect(pinCubit.state.step, PinSetupStep.create);
    });

    test('PIN cannot be changed after successful confirmation', () {
      for (var i = 0; i < 6; i++) {
        pinCubit.addDigit('1');
      }

      for (var i = 0; i < 6; i++) {
        pinCubit.addDigit('1');
      }

      pinCubit.addDigit('2');
      pinCubit.removeDigit();
      pinCubit.clearPin();

      expect(pinCubit.state.step, PinSetupStep.biometric);
      expect(pinCubit.state.pin, isEmpty);
    });

    test('isComplete reflects the current PIN length', () {
      expect(const PinState().isComplete, isFalse);
      expect(const PinState(pin: '12345').isComplete, isFalse);
      expect(const PinState(pin: '123456').isComplete, isTrue);
    });
  });
}
