import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_card.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_cubit.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_state.dart';

class CreatePinStatus extends StatelessWidget {
  const CreatePinStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PinCubit, PinState>(
      builder: (context, state) {
        final statusLabel = switch (state.step) {
          PinSetupStep.create => 'CREATE PIN',
          PinSetupStep.confirm => 'CONFIRM PIN',
          PinSetupStep.biometric => 'PIN CONFIRMED',
        };

        final digitLabel = state.step == PinSetupStep.biometric
            ? 'MATCHED'
            : '${state.pin.length} / 6 DIGITS';

        return AppCard(
          backgroundColor: AppColorScheme.surfaceContainer,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        size: AppSizes.iconSmall,
                        color: AppColorScheme.actionAccent,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Flexible(
                        child: Text(
                          statusLabel,
                          style: AppTypography.label,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    digitLabel,
                    style: AppTypography.secondary.copyWith(
                      color: AppColorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ...List.generate(
                    6,
                    (index) => Container(
                      height: AppSizes.loadingIndicator,
                      width: AppSizes.loadingIndicator,
                      margin: const EdgeInsets.only(left: AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: index < state.pin.length
                            ? AppColorScheme.actionAccent
                            : AppColorScheme.background.withValues(
                                alpha: 0.5,
                              ),
                        border: Border.all(
                          width: 1,
                          color: AppColorScheme.outlineVariant,
                        ),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              if (state.hasError) ...[
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'PINs do not match. Please try again.',
                  textAlign: TextAlign.center,
                  style: AppTypography.secondary.copyWith(
                    color: AppColorScheme.error,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
