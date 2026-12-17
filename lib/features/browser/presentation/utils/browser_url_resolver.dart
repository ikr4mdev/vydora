class BrowserUrlResolver {
  const BrowserUrlResolver._();

  static Uri resolve(String input) {
    final trimmed = input.trim();

    if (trimmed.isEmpty) {
      throw ArgumentError.value(input, 'input', 'must not be empty');
    }

    final lower = trimmed.toLowerCase();

    if (lower.startsWith('http://') || lower.startsWith('https://')) {
      final uri = Uri.tryParse(trimmed);
      if (uri != null && uri.host.isNotEmpty) {
        return uri;
      }
    }

    if (trimmed.contains('.') && !trimmed.contains(' ')) {
      final uri = Uri.tryParse('https://$trimmed');
      if (uri != null && uri.host.isNotEmpty) {
        return uri;
      }
    }

    return Uri.https('www.google.com', '/search', {'q': trimmed});
  }
}
