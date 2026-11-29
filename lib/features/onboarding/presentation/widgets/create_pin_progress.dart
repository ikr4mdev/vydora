import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_cubit.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_state.dart';

class CreatePinProgress extends StatelessWidget {
  const CreatePinProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PinCubit, PinState>(
      buildWhen: (previous, current) => previous.step != current.step,
      builder: (context, state) {
        final currentStep = switch (state.step) {
          PinSetupStep.create => 1,
          PinSetupStep.confirm => 2,
          PinSetupStep.biometric => 3,
        };

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _PillContainer(
              label: 'STEP $currentStep OF 3',
              progress: true,
            ),
            _PillContainer(
              label: 'PRIVATE',
              icon: Icons.lock,
            ),
          ],
        );
      },
    );
  }
}

class _PillContainer extends StatelessWidget {
  const _PillContainer({
    this.icon = Icons.lock,
    required this.label,
    this.progress = false,
  });

  final IconData icon;
  final String label;
  final bool progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColorScheme.surfaceContainer,
        borderRadius: AppRadius.full,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!progress)
            Icon(
              icon,
              size: AppSizes.iconXSmall,
              color: AppColorScheme.onSurface,
            )
          else
            Container(
              height: 8,
              width: 8,
              decoration: BoxDecoration(
                color: AppColorScheme.actionAccent,
                shape: BoxShape.circle,
              ),
            ),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.secondary.copyWith(
                color: AppColorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
