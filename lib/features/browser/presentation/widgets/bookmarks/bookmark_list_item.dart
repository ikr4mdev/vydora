import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_favicon.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_cubit.dart';
import 'package:vydora/features/browser/presentation/bloc/browser/browser_cubit.dart';
import 'package:vydora/features/browser/presentation/models/browser_bookmark.dart';
import 'package:vydora/features/browser/presentation/widgets/bookmark_form/bookmark_form_sheet.dart';

class BookmarkListItem extends StatelessWidget {
  const BookmarkListItem({super.key, required this.bookmark});

  final BrowserBookmark bookmark;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(bookmark.url),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: const Text(
              'Delete bookmark?',
              style: AppTypography.headingSmall,
            ),
            content: Text(
              'Remove "${bookmark.title}" from your bookmarks?',
              style: AppTypography.body,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text(
                  'Cancel',
                  style: AppTypography.button,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(
                  'Delete',
                  style: AppTypography.button.copyWith(
                    color: AppColorScheme.error,
                  ),
                ),
              ),
            ],
          ),
        );
        return confirmed ?? false;
      },
      onDismissed: (_) {
        context.read<BookmarksCubit>().removeBookmark(bookmark.url);
      },

      background: Container(
        color: AppColorScheme.errorContainer,
        padding: EdgeInsets.only(right: AppSpacing.lg),
        child: Align(
          alignment: Alignment.centerRight,
          child: Icon(
            PhosphorIconsRegular.trash,
            size: AppSizes.iconLarge,
            color: AppColorScheme.error,
          ),
        ),
      ),
      child: InkWell(
        onTap: () => context.read<BrowserCubit>().openWebsite(bookmark.url),
        onLongPress: () {
          BookmarkFormSheet.show(context, bookmark: bookmark);
        },
        child: Row(
          children: [
            AppFavicon(
              faviconUrl: bookmark.faviconUrl,
            ),
            const SizedBox(
              width: AppSpacing.md,
            ),
            Expanded(
              child: _BookmarkItemTile(
                title: bookmark.title,
                url: bookmark.url,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookmarkItemTile extends StatelessWidget {
  const _BookmarkItemTile({required this.title, required this.url});

  final String title;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: AppTypography.headingSmall.copyWith(
            color: AppColorScheme.onSurface,
          ),
        ),
        const SizedBox(
          height: AppSpacing.xs,
        ),
        Text(
          url,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: AppTypography.secondary.copyWith(
            color: AppColorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
