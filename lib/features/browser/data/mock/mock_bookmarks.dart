import 'package:vydora/features/browser/presentation/models/browser_bookmark.dart';

class MockBookmarks {
  const MockBookmarks._();

  static const List<BrowserBookmark> bookmarks = [
    BrowserBookmark(
      title: 'YouTube',
      url: 'https://www.youtube.com',
      faviconUrl: 'https://www.youtube.com/favicon.ico',
    ),
    BrowserBookmark(
      title: 'Google',
      url: 'https://www.google.com',
      faviconUrl: 'https://www.google.com/favicon.ico',
    ),
    BrowserBookmark(
      title: 'GitHub',
      url: 'https://github.com',
      faviconUrl: 'https://github.com/favicon.ico',
    ),
    BrowserBookmark(
      title: 'Instagram',
      url: 'https://www.instagram.com',
      faviconUrl: 'https://www.instagram.com/favicon.ico',
    ),
    BrowserBookmark(
      title: 'Stack Overflow',
      url: 'https://stackoverflow.com',
      faviconUrl: 'https://stackoverflow.com/favicon.ico',
    ),
  ];
}
