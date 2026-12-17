import 'package:get_it/get_it.dart';
import 'package:vydora/features/browser/presentation/bloc/browser/browser_cubit.dart';
import 'package:vydora/features/onboarding/data/repositories/biometric/biometric_repository_impl.dart';
import 'package:vydora/features/onboarding/data/services/biometric/biometric_service.dart';
import 'package:vydora/features/onboarding/data/services/biometric/biometric_service_impl.dart';
import 'package:vydora/features/onboarding/domain/repositories/biometric/biometric_repository.dart';
import 'package:vydora/features/onboarding/domain/usecases/authenticate_with_biometrics.dart';
import 'package:vydora/features/onboarding/domain/usecases/cancel_biometric_authentication.dart';
import 'package:vydora/features/onboarding/domain/usecases/check_biometric_availability.dart';
import 'package:vydora/features/onboarding/presentation/cubit/biometric/biometric_cubit.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_cubit.dart';

final GetIt getIt = GetIt.instance;

void setupDependencies() {
  setupBiometricDependencies();

  // Browsers
  setupBrowserDependencies();
}

void setupBiometricDependencies() {
  // Reuse services and use cases; create a fresh Cubit per request.
  getIt.registerLazySingleton<BiometricService>(
    () => BiometricServiceImpl(),
  );

  getIt.registerLazySingleton<BiometricRepository>(
    () => BiometricRepositoryImpl(
      biometricService: getIt<BiometricService>(),
    ),
  );

  getIt.registerLazySingleton<CheckBiometricAvailabilityUseCase>(
    () => CheckBiometricAvailabilityUseCase(
      biometricRepository: getIt<BiometricRepository>(),
    ),
  );

  getIt.registerLazySingleton<AuthenticateWithBiometricsUseCase>(
    () => AuthenticateWithBiometricsUseCase(
      biometricRepository: getIt<BiometricRepository>(),
    ),
  );

  getIt.registerLazySingleton<CancelBiometricAuthenticationUseCase>(
    () => CancelBiometricAuthenticationUseCase(
      biometricRepository: getIt<BiometricRepository>(),
    ),
  );

  getIt.registerFactory<BiometricCubit>(
    () => BiometricCubit(
      checkAvailability: getIt<CheckBiometricAvailabilityUseCase>(),
      authenticateWithBiometrics: getIt<AuthenticateWithBiometricsUseCase>(),
      cancelBiometricAuthentication:
          getIt<CancelBiometricAuthenticationUseCase>(),
    ),
  );
}

void setupBrowserDependencies() {
  getIt.registerFactory<BrowserCubit>(() => BrowserCubit());
  getIt.registerLazySingleton<BookmarksCubit>(() => BookmarksCubit());
}
