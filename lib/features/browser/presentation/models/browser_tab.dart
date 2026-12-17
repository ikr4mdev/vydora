import 'package:equatable/equatable.dart';

class BrowserTab extends Equatable {
  final String id;
  final String url;
  final String title;
  final String? faviconUrl;

  const BrowserTab({
    required this.id,
    required this.url,
    required this.title,
    this.faviconUrl,
  });

  BrowserTab copyWith({
    String? id,
    String? url,
    String? title,
    String? faviconUrl,
    bool clearFaviconUrl = false,
  }) {
    return BrowserTab(
      id: id ?? this.id,
      url: url ?? this.url,
      title: title ?? this.title,
      faviconUrl: clearFaviconUrl ? null : (faviconUrl ?? this.faviconUrl),
    );
  }

  @override
  List<Object?> get props => [id, url, title, faviconUrl];
}
