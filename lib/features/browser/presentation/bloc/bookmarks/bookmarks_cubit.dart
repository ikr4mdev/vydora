import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_state.dart';
import 'package:vydora/features/browser/presentation/models/browser_bookmark.dart';

class BookmarksCubit extends Cubit<BookmarksState> {
  BookmarksCubit() : super(const BookmarksState.initial());

  void addBookmark(BrowserBookmark bookmark) {
    final exists = state.bookmarks.any(
      (b) => b.url == bookmark.url,
    );
    if (exists) return;

    final updatedBookmarks = [...state.bookmarks, bookmark];
    emit(state.copyWith(bookmarks: updatedBookmarks));
  }

  void removeBookmark(String url) {
    final List<BrowserBookmark> updated = state.bookmarks
        .where(
          (bookmark) => bookmark.url != url,
        )
        .toList();

    emit(state.copyWith(bookmarks: updated));
  }

  void updateBookmark(String oldUrl, BrowserBookmark updatedBookmark) {
    final updated = state.bookmarks
        .map((b) => b.url == oldUrl ? updatedBookmark : b)
        .toList();
    emit(state.copyWith(bookmarks: updated));
  }

  void searchBookmarks(String query) {
    query = query.trim();
    emit(state.copyWith(searchQuery: query));
  }
}
