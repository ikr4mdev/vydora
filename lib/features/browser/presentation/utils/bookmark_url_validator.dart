class BookmarkUrlValidator {
  const BookmarkUrlValidator._();

  static const Set<String> _allowedSchemes = {'http', 'https'};

  static String? validate(String? input) {
    final trimmed = input?.trim() ?? '';

    if (trimmed.isEmpty) {
      return 'Please enter a URL.';
    }

    final uri = _tryParse(trimmed);

    if (uri == null) {
      return 'Enter a valid URL, e.g. https://example.com';
    }

    if (!_allowedSchemes.contains(uri.scheme.toLowerCase())) {
      return 'Only HTTP and HTTPS URLs are supported.';
    }

    if (!uri.hasAuthority || uri.host.isEmpty) {
      return 'Enter a valid URL with a host, e.g. https://example.com';
    }

    if (!_isValidHost(uri.host)) {
      return 'Enter a valid host, e.g. example.com';
    }

    return null;
  }

  static String? normalize(String? input) {
    if (validate(input) != null) return null;

    final trimmed = input!.trim();
    final uri = _tryParse(trimmed)!;

    final normalized = uri.replace(
      scheme: uri.scheme.toLowerCase(),
      path: uri.path == '/' ? '' : uri.path,
    );

    return normalized.toString();
  }

  static Uri? _tryParse(String input) {
    final hasScheme = RegExp(r'^[a-zA-Z][a-zA-Z0-9+\-.]*://').hasMatch(input);

    final candidate = hasScheme ? input : 'https://$input';

    try {
      final uri = Uri.parse(candidate);
      if (uri.scheme.isEmpty) return null;
      return uri;
    } on FormatException {
      return null;
    }
  }

  static bool _isValidHost(String host) {
    if (host.isEmpty || host.contains(' ')) return false;

    if (host.contains(':')) {
      return RegExp(r'^[0-9a-fA-F:]+$').hasMatch(host);
    }

    return RegExp(
      r'^(?=.{1,253}$)[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$',
    ).hasMatch(host);
  }
}
