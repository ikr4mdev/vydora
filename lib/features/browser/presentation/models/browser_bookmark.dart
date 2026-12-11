class BrowserBookmark {
  final String title;
  final String url;
  final String? faviconUrl;

  const BrowserBookmark({
    required this.title,
    required this.url,
    this.faviconUrl,
  });
}
