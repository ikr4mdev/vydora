import 'package:phosphor_icons/phosphor_icons.dart';

class BrowserShortcut {
  const BrowserShortcut({
    required this.name,
    required this.icon,
    required this.url,
  });

  final String name;
  final PhosphorIconData icon;
  final String url;
}
