import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_colors.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_card.dart';
import 'package:vydora/core/widgets/network_image_states.dart';
import 'package:vydora/features/browser/presentation/models/browser_history_item.dart';
import 'package:vydora/features/browser/presentation/utils/constants/browser_home_constants.dart';
import 'package:vydora/features/browser/presentation/widgets/browser_home/browser_home_header.dart';
import 'package:timeago/timeago.dart' as timeago;

class BrowserRecentlyVisited extends StatelessWidget {
  const BrowserRecentlyVisited({super.key});

  @override
  Widget build(BuildContext context) {
    final history = BrowserHomeConstants.browserHistory;

    final visibleHistoryCount = history.length.clamp(
      0,
      BrowserHomeConstants.maxRecentWebsites,
    );

    return Column(
      children: [
        const BrowserHomeHeader(
          title: BrowserHomeConstants.browserHistoryTitle,
        ),

        const SizedBox(
          height: AppSpacing.md,
        ),

        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          scrollDirection: Axis.vertical,
          itemCount: visibleHistoryCount,
          itemBuilder: (context, index) => _RecentlyVisitedCard(
            historyItem: history[index],
          ),
        ),
      ],
    );
  }
}

class _RecentlyVisitedCard extends StatelessWidget {
  const _RecentlyVisitedCard({required this.historyItem});

  final BrowserHistoryItem historyItem;

  @override
  Widget build(BuildContext context) {
    final faviconUrl = historyItem.faviconUrl;
    final hasFavicon = faviconUrl != null && faviconUrl.trim().isNotEmpty;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.md),
        backgroundColor: AppColorScheme.surfaceContainer,
        border: BoxBorder.all(width: 1, color: AppColors.outlineVariant),
        borderRadius: AppRadius.md,
        child: Row(
          children: [
            AppCard(
              backgroundColor: AppColorScheme.surfaceContainerHigh,
              border: BoxBorder.all(width: 1, color: AppColors.outlineVariant),
              borderRadius: AppRadius.md,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: hasFavicon
                  ? CachedNetworkImage(
                      imageUrl: faviconUrl,
                      fit: BoxFit.cover,
                      width: AppSizes.iconMedium,
                      height: AppSizes.iconMedium,
                      filterQuality: FilterQuality.medium,
                      fadeInDuration: const Duration(milliseconds: 200),
                      placeholder: (context, url) =>
                          const NetworkImagePlaceholder(),
                      errorWidget: (context, url, error) =>
                          const NetworkImageFallback(
                            icon: PhosphorIconsRegular.globeX,
                            iconSize: AppSizes.iconMedium,
                            color: Colors.transparent,
                          ),
                    )
                  : const NetworkImageFallback(
                      icon: PhosphorIconsRegular.globeX,
                      iconSize: AppSizes.iconMedium,
                      color: Colors.transparent,
                    ),
            ),
            const SizedBox(
              width: AppSpacing.sm,
            ),
            Flexible(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          historyItem.title,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: AppTypography.body,
                        ),
                        const SizedBox(
                          height: AppSpacing.xs,
                        ),
                        Text(
                          Uri.parse(historyItem.url).host,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: AppTypography.label.copyWith(
                            color: AppColorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Flexible(
                    child: Text(
                      timeago
                          .format(
                            historyItem.visitedAt,
                            locale: 'en_short',
                          )
                          .replaceFirst("~", ""),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: AppTypography.secondary.copyWith(
                        color: AppColorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
