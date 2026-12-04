import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_colors.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/home/presentation/widgets/storage_breakdown.dart';

class SecureStorageCard extends StatelessWidget {
  const SecureStorageCard({
    super.key,
    required this.usedBytes,
    required this.totalDeviceBytes,
  });

  final int usedBytes;
  final int totalDeviceBytes;

  double get _usageRatio {
    if (totalDeviceBytes <= 0) return 0;

    return (usedBytes / totalDeviceBytes).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.screenPadding,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: AppRadius.lg,
        border: Border.all(
          color: AppColorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.donut_large,
                    size: AppSizes.iconLarge,
                    color: AppColors.actionAccent,
                  ),
                  SizedBox(
                    width: AppSpacing.sm,
                  ),
                  Text(
                    "Secure Enclave \nAllocation",
                    style: AppTypography.headingMedium.copyWith(
                      color: AppColorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                padding: AppSpacing.pillPadding,
                decoration: BoxDecoration(
                  color: AppColorScheme.background,
                  borderRadius: AppRadius.full,
                ),
                child: Text(
                  '${(_usageRatio * 100).toStringAsFixed(1)}% USED',
                  style: AppTypography.pill.copyWith(
                    color: AppColorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          Row(
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: _usageRatio,
                        strokeWidth: 12,
                        strokeCap: StrokeCap.round,
                        backgroundColor: AppColors.surfaceContainerHighest,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.actionAccent,
                        ),
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '48.2',
                          style: AppTypography.headingSmall.copyWith(
                            color: AppColorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(
                          height: AppSpacing.xs,
                        ),
                        Text(
                          'GB / 128 GB',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: AppTypography.secondary.copyWith(
                            color: AppColorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: AppSpacing.lg,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StorageBreakdown(
                      label: "Photos",
                      consume: "28.4",
                      progressColor: AppColorScheme.actionAccent,
                    ),
                    StorageBreakdown(
                      label: "Videos",
                      consume: "16.1",
                      progressColor: AppColorScheme.tertiary,
                    ),
                    StorageBreakdown(
                      label: "Documents",
                      consume: "3.7",
                      progressColor: AppColorScheme.outline,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
