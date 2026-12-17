import 'package:equatable/equatable.dart';
import 'package:vydora/features/browser/data/mock/mock_bookmarks.dart';
import 'package:vydora/features/browser/presentation/models/browser_bookmark.dart';

class BookmarksState extends Equatable {
  final List<BrowserBookmark> bookmarks;
  final String searchQuery;

  const BookmarksState({required this.bookmarks, required this.searchQuery});

  const BookmarksState.initial()
    : this(bookmarks: MockBookmarks.bookmarks, searchQuery: "");

  BookmarksState copyWith({
    List<BrowserBookmark>? bookmarks,
    String? searchQuery,
  }) {
    return BookmarksState(
      bookmarks: bookmarks ?? this.bookmarks,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  List<BrowserBookmark> get filteredBookmarks {
    if (searchQuery.isEmpty) return bookmarks;

    final search = searchQuery.toLowerCase();

    return bookmarks
        .where(
          (filter) =>
              filter.title.toLowerCase().contains(search) ||
              filter.url.toLowerCase().contains(search),
        )
        .toList();
  }

  @override
  List<Object?> get props => [bookmarks, searchQuery];
}
