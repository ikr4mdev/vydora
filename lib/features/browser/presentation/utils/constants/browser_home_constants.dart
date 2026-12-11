import 'package:material_ui/material_ui.dart';
import 'package:vydora/features/browser/presentation/models/browser_bookmark.dart';
import 'package:vydora/features/browser/presentation/models/browser_history_item.dart';
import 'package:vydora/features/browser/presentation/models/browser_shortcut.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

abstract final class BrowserHomeIcons {
  static const shield = Icons.shield;
  static const youtube = PhosphorIconsFill.youtubeLogo;
  static const tiktok = PhosphorIconsFill.tiktokLogo;
  static const instagram = PhosphorIconsFill.instagramLogo;
  static const google = PhosphorIconsFill.googleLogo;
  static const facebook = PhosphorIconsFill.facebookLogo;

  // Add bookmark icon
  static const addBookmark = PhosphorIconsBold.plus;
  static const viewAll = PhosphorIconsRegular.arrowRight;
  static const browser = PhosphorIconsRegular.globe;
}

abstract final class BrowserHomeConstants {
  // Browser Home
  static const List<BrowserShortcut> shortcuts = [
    BrowserShortcut(
      name: 'Google',
      icon: BrowserHomeIcons.google,
      url: 'https://www.google.com',
    ),
    BrowserShortcut(
      name: 'Facebook',
      icon: BrowserHomeIcons.facebook,
      url: 'https://www.facebook.com',
    ),
    BrowserShortcut(
      name: 'YouTube',
      icon: BrowserHomeIcons.youtube,
      url: 'https://www.youtube.com',
    ),
    BrowserShortcut(
      name: 'TikTok',
      icon: BrowserHomeIcons.tiktok,
      url: 'https://www.tiktok.com',
    ),
    BrowserShortcut(
      name: 'Instagram',
      icon: BrowserHomeIcons.instagram,
      url: 'https://www.instagram.com',
    ),
  ];

  static const String title = 'VYDORA';
  static const String searchHint = 'Search or enter an address';

  static const int maxBookmarks = 3;
  static const int maxRecentWebsites = 6;

  // Bookmarks
  static const String bookmarksTitle = 'Bookmarks';
  static const String addBookmarkLabel = 'Add Bookmark';
  static const String viewAllBookmarks = 'View All';

  static const List<BrowserBookmark> bookmarks = [
    BrowserBookmark(
      title: "YouTube",
      url: "https://www.youtube.com",
      faviconUrl: "https://www.youtube.com/favicon.ico",
    ),
    BrowserBookmark(
      title: "Google",
      url: "https://www.google.com",
      faviconUrl: "https://www.google.com/favicon.ico",
    ),
    BrowserBookmark(
      title: "GitHub",
      url: "https://github.com",
      faviconUrl: "https://github.com/favicon.ico",
    ),
  ];

  //

  static const String browserHistoryTitle = 'Recently Visited';

  static List<BrowserHistoryItem> browserHistory = [
    BrowserHistoryItem(
      title: "GitHub",
      url: "https://github.com",
      faviconUrl: "https://github.com/favicon.ico",
      visitedAt: DateTime.now(),
    ),
    BrowserHistoryItem(
      title: "YouTube",
      url: "https://www.youtube.com",
      faviconUrl: "https://www.youtube.com/favicon.ico",
      visitedAt: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    BrowserHistoryItem(
      title: "Google",
      url: "https://www.google.com",
      faviconUrl: "https://www.google.com/favicon.ico",
      visitedAt: DateTime.now().subtract(const Duration(minutes: 20)),
    ),
    BrowserHistoryItem(
      title: "Stack Overflow",
      url: "https://stackoverflow.com",
      faviconUrl: "https://stackoverflow.com/favicon.ico",
      visitedAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    BrowserHistoryItem(
      title: "Flutter",
      url: "https://flutter.dev",
      faviconUrl: "https://flutter.dev/favicon.ico",
      visitedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    BrowserHistoryItem(
      title: "Reddit",
      url: "https://www.reddit.com",
      faviconUrl: "https://www.reddit.com/favicon.ico",
      visitedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];
}
