import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_button.dart';

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.actionLabel,
    this.onActionPressed,
  }) : assert(
         (actionLabel == null) == (onActionPressed == null),
       );

  final IconData icon;
  final String title;
  final String description;
  final String? actionLabel;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: 80,
          width: 80,
          decoration: BoxDecoration(
            color: AppColorScheme.surfaceContainer,
            borderRadius: AppRadius.xl,
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: AppSizes.iconXLarge,
            color: AppColorScheme.actionAccent,
          ),
        ),

        const SizedBox(
          height: AppSpacing.xl,
        ),

        SizedBox(
          width: 280,
          child: Text(
            title,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: AppTypography.headingMedium.copyWith(fontSize: 22),
          ),
        ),

        const SizedBox(
          height: AppSpacing.xs,
        ),

        SizedBox(
          width: 280,
          child: Text(
            description,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 3,
            style: AppTypography.body.copyWith(
              color: AppColorScheme.onSurfaceVariant,
              fontWeight: FontWeight.normal,
              fontSize: 14,
            ),
          ),
        ),

        if (actionLabel != null) ...[
          const SizedBox(
            height: AppSpacing.xl,
          ),

          AppButton(
            label: actionLabel!,
            trailingIcon: Icons.add,
            onPressed: onActionPressed,
            iconSize: AppSizes.iconMedium,
          ),
        ],
      ],
    );
  }
}
