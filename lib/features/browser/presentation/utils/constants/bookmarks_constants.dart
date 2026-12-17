import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

abstract final class BookmarksConstants {
  // Text
  static const String title = 'Bookmarks';
  static const String searchHint = 'Search bookmarks';

  // Empty states
  static const String noBookmarksTitle = 'No bookmarks yet';
  static const String noBookmarksDescription =
      'Save your favorite websites to find them here.';

  static const String noSearchResultsTitle = 'No bookmarks found';
  static const String noSearchResultsDescription =
      'Try a different search term.';
}

abstract final class BookmarksIcons {
  static const IconData searchIcon = PhosphorIconsRegular.magnifyingGlass;
  static const IconData noBookmarksIcon = PhosphorIconsRegular.bookmarkSimple;
  static const IconData noSearchResultsIcon =
      PhosphorIconsRegular.magnifyingGlassMinus;

  // header
  static const IconData clear = PhosphorIconsRegular.x;
  static const IconData backIcon = PhosphorIconsRegular.arrowLeft;
  static const IconData addIcon = PhosphorIconsRegular.plus;
}
