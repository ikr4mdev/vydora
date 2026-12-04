import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_card.dart';

class BiometricBenefits extends StatelessWidget {
  const BiometricBenefits({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          _BenefitItem(
            icon: Icons.verified_user_outlined,
            title: 'Privacy-First Authentication',
            description:
                'Biometric verification is handled by your device\'s '
                'supported authentication system.',
          ),
          SizedBox(height: AppSpacing.lg),
          _BenefitItem(
            icon: Icons.lock_outline,
            title: 'PIN Fallback',
            description:
                'Your six-digit PIN remains available whenever biometric '
                'authentication isn\'t available.',
          ),
          SizedBox(height: AppSpacing.lg),
          _BenefitItem(
            icon: Icons.bolt_outlined,
            title: 'Quick Access',
            description:
                'Unlock your vault conveniently without entering your PIN '
                'every time.',
          ),
        ],
      ),
    );
  }
}

class _BenefitItem extends StatelessWidget {
  const _BenefitItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: AppSizes.iconLarge,
            color: AppColorScheme.tertiary,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.body.copyWith(
                  color: AppColorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                description,
                style: AppTypography.secondary.copyWith(
                  color: AppColorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
