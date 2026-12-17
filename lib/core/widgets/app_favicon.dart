import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/core/widgets/app_card.dart';
import 'package:vydora/core/widgets/network_image_states.dart';

class AppFavicon extends StatelessWidget {
  const AppFavicon({
    super.key,
    this.faviconUrl,
    this.size = AppSizes.iconMedium,
    this.fallbackIcon = PhosphorIconsRegular.globeX,
  });

  final String? faviconUrl;
  final double size;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final hasFavicon = faviconUrl != null && faviconUrl!.trim().isNotEmpty;

    return AppCard(
      backgroundColor: AppColorScheme.surfaceContainerHigh,
      border: BoxBorder.all(
        width: 1,
        color: AppColorScheme.outlineVariant,
      ),
      borderRadius: AppRadius.md,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: hasFavicon
          ? CachedNetworkImage(
              imageUrl: faviconUrl!,
              fit: BoxFit.cover,
              width: size,
              height: size,
              filterQuality: FilterQuality.medium,
              fadeInDuration: const Duration(milliseconds: 200),
              placeholder: (context, url) => const NetworkImagePlaceholder(),
              errorWidget: (context, url, error) => NetworkImageFallback(
                icon: fallbackIcon,
                iconSize: size,
                color: Colors.transparent,
              ),
            )
          : NetworkImageFallback(
              icon: fallbackIcon,
              iconSize: size,
              color: Colors.transparent,
            ),
    );
  }
}
