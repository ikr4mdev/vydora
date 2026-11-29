enum PinSetupStep {
  create,
  confirm,
  biometric,
}

class PinState {
  const PinState({
    this.pin = '',
    this.step = PinSetupStep.create,
    this.hasError = false,
  });

  final String pin;
  final PinSetupStep step;
  final bool hasError;

  bool get isComplete => pin.length == 6;
}
