import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_cubit.dart';

class CreatePinKeypad extends StatelessWidget {
  const CreatePinKeypad({
    super.key,
  });
  static const List<List<String>> _digitRows = [
    ['1', '2', '3'],
    ['4', '5', '6'],
    ['7', '8', '9'],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        for (var row = 0; row < _digitRows.length; row++) ...[
          if (row > 0) const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              for (var column = 0; column < 3; column++) ...[
                Expanded(
                  child: _KeyPads(
                    label: _digitRows[row][column],
                    onTap: () => context.read<PinCubit>().addDigit(
                      _digitRows[row][column],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],

        const SizedBox(height: AppSpacing.md),

        Row(
          children: [
            const Expanded(child: SizedBox.shrink()),
            Expanded(
              child: Center(
                child: _KeyPads(
                  label: '0',
                  onTap: () => context.read<PinCubit>().addDigit('0'),
                ),
              ),
            ),
            Expanded(
              child: _KeyPads(
                icon: Icons.backspace_outlined,
                onTap: () => context.read<PinCubit>().removeDigit(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _KeyPads extends StatelessWidget {
  const _KeyPads({
    this.label,
    this.icon,
    this.onTap,
  }) : assert(
         (label == null) != (icon == null),
         'Provide either a label or an icon, but not both.',
       );

  final String? label;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = icon != null
        ? Icon(
            icon,
            size: AppSizes.iconMedium,
            color: AppColorScheme.onSurface,
          )
        : Text(
            label!,
            style: AppTypography.button.copyWith(
              color: AppColorScheme.onSurface,
              fontSize: 18,
            ),
          );

    final child = label != null
        ? Semantics(
            button: true,
            excludeSemantics: true,
            label: 'Digit $label',
            child: content,
          )
        : Semantics(
            button: true,
            excludeSemantics: true,
            label: 'Delete last digit',
            child: content,
          );

    return Center(
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Ink(
            width: AppSizes.keypadKeySize + 10,
            height: AppSizes.keypadKeySize + 10,
            decoration: BoxDecoration(
              color: AppColorScheme.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
