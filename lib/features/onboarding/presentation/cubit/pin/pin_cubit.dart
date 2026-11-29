import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_state.dart';

class PinCubit extends Cubit<PinState> {
  PinCubit() : super(const PinState());

  String? _createdPin;

  void addDigit(String digit) {
    if (state.isComplete) return;
    if (state.step == PinSetupStep.biometric) return;
    if (!RegExp(r'^[0-9]$').hasMatch(digit)) return;

    final updatedPin = state.pin + digit;

    if (updatedPin.length < 6) {
      emit(
        PinState(
          pin: updatedPin,
          step: state.step,
        ),
      );
      return;
    }

    switch (state.step) {
      case PinSetupStep.create:
        _createdPin = updatedPin;

        emit(
          const PinState(
            step: PinSetupStep.confirm,
          ),
        );

      case PinSetupStep.confirm:
        if (updatedPin == _createdPin) {
          emit(
            const PinState(
              step: PinSetupStep.biometric,
            ),
          );
        } else {
          emit(
            const PinState(
              step: PinSetupStep.confirm,
              hasError: true,
            ),
          );
        }

      case PinSetupStep.biometric:
        return;
    }
  }

  void removeDigit() {
    if (state.pin.isEmpty) return;
    if (state.step == PinSetupStep.biometric) return;

    emit(
      PinState(
        pin: state.pin.substring(0, state.pin.length - 1),
        step: state.step,
      ),
    );
  }

  void clearPin() {
    if (state.step == PinSetupStep.biometric) return;

    emit(PinState(step: state.step));
  }
}
