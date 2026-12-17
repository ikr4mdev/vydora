import 'package:equatable/equatable.dart';
import 'package:vydora/features/browser/presentation/models/browser_tab.dart';

enum BrowserPage { home, web, bookmarks }

class BrowserState extends Equatable {
  final BrowserPage currentPage;
  final List<BrowserTab> tabs;
  final String? activeTabId;
  final bool canGoBack;
  final bool canGoForward;

  const BrowserState({
    required this.currentPage,
    required this.tabs,
    required this.activeTabId,
    required this.canGoBack,
    required this.canGoForward,
  });

  const BrowserState.home()
    : this(
        currentPage: BrowserPage.home,
        tabs: const [],
        activeTabId: null,
        canGoBack: false,
        canGoForward: false,
      );

  BrowserTab? get activeTab {
    final id = activeTabId;
    if (id == null) return null;

    for (final tab in tabs) {
      if (tab.id == id) return tab;
    }

    return null;
  }

  BrowserState copyWith({
    BrowserPage? currentPage,
    List<BrowserTab>? tabs,
    String? activeTabId,
    bool? canGoBack,
    bool? canGoForward,
    bool clearActiveTabId = false,
  }) {
    return BrowserState(
      currentPage: currentPage ?? this.currentPage,
      tabs: tabs ?? this.tabs,
      activeTabId: clearActiveTabId ? null : (activeTabId ?? this.activeTabId),
      canGoBack: canGoBack ?? this.canGoBack,
      canGoForward: canGoForward ?? this.canGoForward,
    );
  }

  @override
  List<Object?> get props => [
    currentPage,
    tabs,
    activeTabId,
    canGoBack,
    canGoForward,
  ];
}
