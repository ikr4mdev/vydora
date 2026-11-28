import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_typography.dart';

class SecurityHeader extends StatelessWidget {
  const SecurityHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: const [
        Flexible(
          child: _SecurityPill(
            label: "PRIVATE VAULT",
            statusIndicator: true,
          ),
        ),

        Flexible(
          child: _SecurityPill(
            label: "PRIVACY FIRST",
            icon: Icons.lock,
          ),
        ),
      ],
    );
  }
}

class _SecurityPill extends StatelessWidget {
  const _SecurityPill({
    this.icon,
    required this.label,
    this.statusIndicator = false,
  });

  final IconData? icon;
  final String label;
  final bool statusIndicator;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: AppColorScheme.surfaceContainerLow,
        borderRadius: AppRadius.full,
        border: Border.all(
          color: AppColorScheme.outlineVariant.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (statusIndicator == true) ...[
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: AppColorScheme.actionAccent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          if (icon != null) ...[
            Icon(
              icon,
              size: AppSizes.iconXSmall,
              color: AppColorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 6),
          ],

          Flexible(
            child: Text(
              label,
              style: AppTypography.label,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
