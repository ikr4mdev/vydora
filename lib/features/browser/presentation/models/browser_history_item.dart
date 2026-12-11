class BrowserHistoryItem {
  final String title;
  final String url;
  final String? faviconUrl;
  final DateTime visitedAt;

  const BrowserHistoryItem({
    required this.title,
    required this.url,
    this.faviconUrl,
    required this.visitedAt,
  });
}
