import 'package:local_auth/local_auth.dart';
import 'package:vydora/features/onboarding/data/services/biometric/biometric_service.dart';

class BiometricServiceImpl implements BiometricService {
  final LocalAuthentication _localAuth = LocalAuthentication();

  @override
  Future<bool> authenticate({
    required String localizedReason,
    bool biometricOnly = true,
    bool sensitiveTransaction = true,
    bool persistAcrossBackgrounding = true,
  }) async {
    return _localAuth.authenticate(
      localizedReason: localizedReason,
      biometricOnly: biometricOnly,
      sensitiveTransaction: sensitiveTransaction,
      persistAcrossBackgrounding: persistAcrossBackgrounding,
    );
  }

  @override
  Future<bool> canCheckBiometrics() async {
    return _localAuth.canCheckBiometrics;
  }

  @override
  Future<bool> cancelAuthentication() async {
    return _localAuth.stopAuthentication();
  }

  @override
  Future<List<BiometricType>> getAvailableBiometrics() {
    return _localAuth.getAvailableBiometrics();
  }

  @override
  Future<bool> isDeviceSupported() async {
    return _localAuth.isDeviceSupported();
  }
}
