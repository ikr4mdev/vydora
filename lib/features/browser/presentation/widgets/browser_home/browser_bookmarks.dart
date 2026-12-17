import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_card.dart';
import 'package:vydora/core/widgets/network_image_states.dart';
import 'package:vydora/features/browser/presentation/models/browser_bookmark.dart';
import 'package:vydora/features/browser/presentation/utils/constants/browser_home_constants.dart';
import 'package:vydora/features/browser/presentation/widgets/browser_home/browser_home_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_cubit.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_state.dart';

class BrowserBookmarks extends StatelessWidget {
  const BrowserBookmarks({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookmarksCubit, BookmarksState>(
      builder: (context, state) {
        final bookmarks = state.bookmarks
            .take(BrowserHomeConstants.maxBookmarks)
            .toList();

        return Column(
          children: [
            BrowserHomeHeader(
              title: BrowserHomeConstants.bookmarksTitle,
              onViewAll: () {},
            ),
            const SizedBox(height: AppSpacing.md),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: AppSpacing.sm,
                crossAxisSpacing: AppSpacing.sm,
                childAspectRatio: 10 / 4,
              ),
              itemCount: bookmarks.length + 1,
              itemBuilder: (context, index) {
                if (index < bookmarks.length) {
                  return _BookmarksCard(bookmark: bookmarks[index]);
                }

                return const _AddMoreBookmarksCard();
              },
            ),
          ],
        );
      },
    );
  }
}

class _BookmarksCard extends StatelessWidget {
  const _BookmarksCard({required this.bookmark});

  final BrowserBookmark bookmark;

  @override
  Widget build(BuildContext context) {
    final faviconUrl = bookmark.faviconUrl;
    final hasFavicon = faviconUrl != null && faviconUrl.trim().isNotEmpty;

    return _BookmarkTile(
      title: bookmark.title,
      subtitle: bookmark.url,
      backgroundColor: AppColorScheme.surfaceContainer,
      leading: hasFavicon
          ? CachedNetworkImage(
              imageUrl: faviconUrl,
              fit: BoxFit.cover,
              width: AppSizes.iconMedium,
              height: AppSizes.iconMedium,
              filterQuality: FilterQuality.medium,
              fadeInDuration: const Duration(milliseconds: 200),
              placeholder: (context, url) => const NetworkImagePlaceholder(),
              errorWidget: (context, url, error) => const NetworkImageFallback(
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
    );
  }
}

class _AddMoreBookmarksCard extends StatelessWidget {
  const _AddMoreBookmarksCard();

  @override
  Widget build(BuildContext context) {
    return _BookmarkTile(
      title: BrowserHomeConstants.addBookmarkLabel,
      backgroundColor: AppColorScheme.surfaceContainerLow,
      leading: Icon(
        BrowserHomeIcons.addBookmark,
        size: AppSizes.iconMedium,
        color: AppColorScheme.onSurface,
      ),
    );
  }
}

class _BookmarkTile extends StatelessWidget {
  const _BookmarkTile({
    required this.title,
    required this.backgroundColor,
    required this.leading,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final Color backgroundColor;
  final Widget leading;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      backgroundColor: backgroundColor,
      border: BoxBorder.all(width: 1, color: AppColorScheme.outlineVariant),
      borderRadius: AppRadius.md,
      child: Row(
        children: [
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.md),
            backgroundColor: AppColorScheme.surfaceContainerHigh,
            border: BoxBorder.all(
              width: 1,
              color: AppColorScheme.outlineVariant,
            ),
            borderRadius: AppRadius.md,
            child: leading,
          ),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: AppTypography.body,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    subtitle!,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: AppTypography.label.copyWith(
                      color: AppColorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
