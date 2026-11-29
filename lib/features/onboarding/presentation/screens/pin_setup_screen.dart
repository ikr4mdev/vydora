import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/features/onboarding/presentation/widgets/create_pin_header.dart';
import 'package:vydora/features/onboarding/presentation/widgets/create_pin_intro.dart';
import 'package:vydora/features/onboarding/presentation/widgets/create_pin_progress.dart';
import 'package:vydora/features/onboarding/presentation/widgets/create_pin_status.dart';
import 'package:vydora/features/onboarding/presentation/widgets/create_pin_keypad.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_cubit.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_state.dart';

class PinSetupScreen extends StatelessWidget {
  const PinSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CreatePinHeader(
        backButton: () {},
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: AppSpacing.screenHorizontalPadding,
                  child: Column(
                    children: [
                      const SizedBox(height: AppSpacing.lg),
                      CreatePinProgress(),
                      const SizedBox(height: AppSpacing.md),

                      CreatePinIntro(),

                      BlocBuilder<PinCubit, PinState>(
                        buildWhen: (previous, current) =>
                            previous.step !=
                            current.step, // or drop entirely — see note below
                        builder: (context, state) {
                          if (state.step == PinSetupStep.biometric) {
                            return const SizedBox.shrink();
                          }

                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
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
    );
  }
}
