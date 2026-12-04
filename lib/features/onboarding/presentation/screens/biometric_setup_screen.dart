import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/features/onboarding/presentation/cubit/biometric/biometric_cubit.dart';
import 'package:vydora/features/onboarding/presentation/cubit/biometric/biometric_state.dart';
import 'package:vydora/features/onboarding/presentation/widgets/biometric_actions.dart';
import 'package:vydora/features/onboarding/presentation/widgets/biometric_benefits.dart';
import 'package:vydora/features/onboarding/presentation/widgets/biometric_intro.dart';
import 'package:vydora/features/onboarding/presentation/widgets/biometric_progress.dart';
import 'package:vydora/features/onboarding/presentation/widgets/biometric_scanner.dart';
import 'package:vydora/core/widgets/app_icon_button.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_typography.dart';

class BiometricSetupScreen extends StatelessWidget {
  const BiometricSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 3,
        scrolledUnderElevation: 3,
        shadowColor: Colors.black.withValues(alpha: 0.35),
        title: Text(
          'Biometric Setup',
          style: AppTypography.headingMedium,
        ),
        centerTitle: true,
        leading: AppIconButton(
          buttonSize: AppSizes.iconXLarge,
          size: AppSizes.iconXLarge,
          icon: Icons.navigate_before,
          onPressed: () {},
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: CircleAvatar(
              backgroundColor: colorScheme.primary,
              radius: AppSizes.iconMedium,
            ),
          ),
        ],
      ),
      body: BlocListener<BiometricCubit, BiometricState>(
        listenWhen: (previous, current) =>
            previous.authStatus != current.authStatus,
        listener: (context, state) {
          switch (state.authStatus) {
            case BiometricAuthStatus.success:
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Authentication successful'),
                ),
              );
              break;
            case BiometricAuthStatus.failure:
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Authentication failed'),
                ),
              );
              break;
            case BiometricAuthStatus.cancelled:
              break;
            case BiometricAuthStatus.lockedOut:
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Biometric authentication locked out'),
                ),
              );
              break;
            case BiometricAuthStatus.error:
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('An error occurred during authentication'),
                ),
              );
              break;
            case BiometricAuthStatus.unavailable:
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Biometric authentication is unavailable'),
                ),
              );
              break;
            case BiometricAuthStatus.idle:
            case BiometricAuthStatus.authenticating:
              break;
          }
        },
        child: BlocBuilder<BiometricCubit, BiometricState>(
          builder: (context, state) {
            return SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: AppSpacing.screenHorizontalPadding,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: AppSpacing.lg),
                            const BiometricProgress(),
                            const SizedBox(height: AppSpacing.xxl),
                            BiometricScanner(
                              status: state.availability,
                              enrolledBiometrics: state.enrolledBiometrics,
                            ),
                            const SizedBox(height: AppSpacing.xxl),
                            const BiometricIntro(),
                            const SizedBox(height: AppSpacing.xxl),
                            const BiometricBenefits(),
                            const SizedBox(height: AppSpacing.xxl),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl,
                      vertical: AppSpacing.sm,
                    ),
                    child: BiometricActions(
                      status: state.availability,
                      isAuthenticating: state.isAuthenticating,
                      onEnable: () =>
                          context.read<BiometricCubit>().authenticate(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
