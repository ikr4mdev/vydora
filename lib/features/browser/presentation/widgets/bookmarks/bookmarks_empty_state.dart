import 'package:material_ui/material_ui.dart';
import 'package:vydora/core/widgets/app_empty_state.dart';
import 'package:vydora/features/browser/presentation/utils/constants/bookmarks_constants.dart';

enum BookmarksEmptyType {
  noBookmarks(
    message: BookmarksConstants.noBookmarksTitle,
    icon: BookmarksIcons.noBookmarksIcon,
    description: BookmarksConstants.noBookmarksDescription,
  ),
  noSearchResults(
    message: BookmarksConstants.noSearchResultsTitle,
    icon: BookmarksIcons.noSearchResultsIcon,
    description: BookmarksConstants.noSearchResultsDescription,
  );

  final String message;
  final IconData icon;
  final String description;

  const BookmarksEmptyType({
    required this.message,
    required this.icon,
    required this.description,
  });
}

class BookmarksEmptyState extends StatelessWidget {
  const BookmarksEmptyState({super.key, required this.type});

  final BookmarksEmptyType type;

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      icon: type.icon,
      title: type.message,
      description: type.description,
    );
  }
}
