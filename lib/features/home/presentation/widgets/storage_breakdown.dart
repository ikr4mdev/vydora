import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

class StorageBreakdown extends StatelessWidget {
  const StorageBreakdown({
    super.key,
    required this.label,
    required this.consume,
    required this.progressColor,
  });

  final String label;
  final String consume;
  final Color progressColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColorScheme.background,
        borderRadius: AppRadius.sm,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: _StoragePill(
              label: label,
              progressColor: progressColor,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            flex: 1,
            child: Text(
              '$consume GB',
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: AppTypography.label.copyWith(
                color: AppColorScheme.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoragePill extends StatelessWidget {
  const _StoragePill({
    required this.label,
    required this.progressColor,
  });

  final String label;
  final Color progressColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: AppSpacing.sm,
          width: AppSpacing.sm,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: progressColor,
          ),
        ),
        const SizedBox(
          width: AppSpacing.sm,
        ),
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: AppTypography.body.copyWith(
              color: AppColorScheme.onSurface,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ],
    );
  }
}
