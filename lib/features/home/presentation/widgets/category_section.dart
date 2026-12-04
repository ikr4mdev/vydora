import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/home/presentation/widgets/category_card.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _CategoryHeader(),
        const SizedBox(height: AppSpacing.sm),
        CategoryCard(
          label: "Photos",
          totalItems: "24",
          icon: Icons.photo_library_outlined,
          onTap: () {},
        ),
        const SizedBox(height: AppSpacing.sm),
        CategoryCard(
          label: "Videos",
          totalItems: "12",
          icon: Icons.video_library_outlined,
          onTap: () {},
        ),
        const SizedBox(height: AppSpacing.sm),
        CategoryCard(
          label: "Documents",
          totalItems: "8",
          icon: Icons.description_outlined,
          onTap: () {},
        ),
      ],
    );
  }
}

class _CategoryHeader extends StatelessWidget {
  const _CategoryHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            "CATEGORIES",
            style: AppTypography.headingMedium,
          ),
        ),

        Flexible(
          child: Text(
            "44 Protected Assets",
            style: AppTypography.label.copyWith(
              color: AppColorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
