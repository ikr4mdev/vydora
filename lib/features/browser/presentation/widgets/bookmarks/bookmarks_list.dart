import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/core/widgets/app_divider.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_cubit.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_state.dart';
import 'package:vydora/features/browser/presentation/widgets/bookmarks/bookmark_list_item.dart';
import 'package:vydora/features/browser/presentation/widgets/bookmarks/bookmarks_empty_state.dart';

class BookmarksList extends StatelessWidget {
  const BookmarksList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<BookmarksCubit, BookmarksState>(
        builder: (context, state) {
          if (state.bookmarks.isEmpty) {
            return BookmarksEmptyState(type: BookmarksEmptyType.noBookmarks);
          }

          if (state.filteredBookmarks.isEmpty) {
            return BookmarksEmptyState(
              type: BookmarksEmptyType.noSearchResults,
            );
          }

          return ListView.separated(
            physics: const BouncingScrollPhysics(),
            itemCount: state.filteredBookmarks.length,
            itemBuilder: (_, index) => BookmarkListItem(
              bookmark: state.filteredBookmarks[index],
            ),
            separatorBuilder: (_, index) => AppDivider(
              thickness: 1,
              color: AppColorScheme.outlineVariant,
            ),
          );
        },
      ),
    );
  }
}
