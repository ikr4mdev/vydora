import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/app/di/injection_container.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/features/onboarding/presentation/cubit/biometric/biometric_cubit.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_cubit.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_state.dart';
import 'package:vydora/features/onboarding/presentation/screens/biometric_setup_screen.dart';
import 'package:vydora/features/onboarding/presentation/widgets/create_pin_header.dart';
import 'package:vydora/features/onboarding/presentation/widgets/create_pin_intro.dart';
import 'package:vydora/features/onboarding/presentation/widgets/create_pin_progress.dart';
import 'package:vydora/features/onboarding/presentation/widgets/create_pin_status.dart';
import 'package:vydora/features/onboarding/presentation/widgets/create_pin_keypad.dart';

class PinSetupScreen extends StatelessWidget {
  const PinSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<PinCubit, PinState>(
      listenWhen: (previous, current) =>
          previous.step != current.step &&
          current.step == PinSetupStep.biometric,
      listener: (context, state) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(
            builder: (_) => BlocProvider<BiometricCubit>(
              create: (_) => getIt<BiometricCubit>()..checkAvailability(),
              child: const BiometricSetupScreen(),
            ),
          ),
        );
      },
      child: Scaffold(
        appBar: CreatePinHeader(
          backButton: () {},
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Padding(
                    padding: AppSpacing.screenHorizontalPadding,
                    child: Column(
                      children: [
                        const SizedBox(height: AppSpacing.lg),
                        const CreatePinProgress(),
                        const SizedBox(height: AppSpacing.md),
                        const CreatePinIntro(),
                        BlocBuilder<PinCubit, PinState>(
                          buildWhen: (previous, current) =>
                              previous.step != current.step,
                          builder: (context, state) {
                            if (state.step == PinSetupStep.biometric) {
                              return const SizedBox.shrink();
                            }

                            return const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(height: AppSpacing.xxl),
                                CreatePinStatus(),
                                SizedBox(height: AppSpacing.xxxl),
                                CreatePinKeypad(),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
