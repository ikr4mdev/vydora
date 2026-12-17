import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/features/browser/presentation/bloc/browser/browser_state.dart';
import 'package:uuid/uuid.dart';
import 'package:vydora/features/browser/presentation/models/browser_tab.dart';

class BrowserCubit extends Cubit<BrowserState> {
  BrowserCubit() : super(const BrowserState.home());

  void openWebsite(String url) {
    final activeTab = state.activeTab;

    if (activeTab != null) {
      final updatedTab = activeTab.copyWith(url: url);
      final updatedTabs = [
        for (final tab in state.tabs) tab.id == activeTab.id ? updatedTab : tab,
      ];

      emit(
        state.copyWith(
          currentPage: BrowserPage.web,
          tabs: updatedTabs,
        ),
      );
      return;
    }

    if (state.tabs.length >= 9) return;

    final newTabId = const Uuid().v4();
    final newTab = BrowserTab(id: newTabId, url: url, title: "New Tab");

    emit(
      state.copyWith(
        currentPage: BrowserPage.web,
        tabs: [...state.tabs, newTab],
        activeTabId: newTabId,
        canGoBack: false,
        canGoForward: false,
      ),
    );
  }

  void openNewTab() {
    if (state.tabs.length >= 9) {
      return;
    }

    final newTabId = const Uuid().v4();

    final newTab = BrowserTab(
      id: newTabId,
      url: "",
      title: "New Tab",
    );

    final updatedTabs = [...state.tabs, newTab];

    emit(
      state.copyWith(
        activeTabId: newTabId,
        currentPage: BrowserPage.home,
        tabs: updatedTabs,
        canGoBack: false,
        canGoForward: false,
      ),
    );
  }

  void switchTab(String tabId) {
    final int index = state.tabs.indexWhere(
      (e) => e.id == tabId,
    );

    if (index == -1) return;

    final BrowserTab tab = state.tabs[index];

    emit(
      state.copyWith(
        activeTabId: tab.id,
        currentPage: tab.url.isEmpty ? BrowserPage.home : BrowserPage.web,
        canGoBack: false,
        canGoForward: false,
      ),
    );
  }

  void closeTab(String tabId) {
    final int index = state.tabs.indexWhere(
      (e) => e.id == tabId,
    );

    if (index == -1) return;

    final remainingTabs = [...state.tabs]..removeAt(index);
    final wasActive = state.activeTabId == tabId;

    if (remainingTabs.isEmpty) {
      emit(
        state.copyWith(
          tabs: const [],
          clearActiveTabId: true,
          currentPage: BrowserPage.home,
          canGoBack: false,
          canGoForward: false,
        ),
      );
      return;
    }

    final String nextActiveTabId;

    if (!wasActive &&
        state.activeTabId != null &&
        remainingTabs.any((e) => e.id == state.activeTabId)) {
      nextActiveTabId = state.activeTabId!;
    } else {
      final leftIndex = index > 0 ? index - 1 : 0;
      nextActiveTabId = remainingTabs[leftIndex].id;
    }

    final nextTab = remainingTabs.firstWhere((e) => e.id == nextActiveTabId);

    final bool activeTabChanged = nextActiveTabId != state.activeTabId;

    emit(
      state.copyWith(
        tabs: remainingTabs,
        activeTabId: nextActiveTabId,
        currentPage: nextTab.url.isEmpty ? BrowserPage.home : BrowserPage.web,
        canGoBack: activeTabChanged ? false : state.canGoBack,
        canGoForward: activeTabChanged ? false : state.canGoForward,
      ),
    );
  }

  void updateNavigationState({
    required String tabId,
    required bool canGoBack,
    required bool canGoForward,
  }) {
    if (tabId != state.activeTabId) return;

    emit(
      state.copyWith(
        canGoBack: canGoBack,
        canGoForward: canGoForward,
      ),
    );
  }

  void updateCurrentTabInfo({
    required String tabId,
    String? url,
    String? title,
    String? faviconUrl,
    bool clearFaviconUrl = false,
  }) {
    final index = state.tabs.indexWhere((e) => e.id == tabId);

    if (index == -1) return;

    final tab = state.tabs[index];

    final updatedTab = tab.copyWith(
      url: url,
      title: title?.trim().isNotEmpty == true ? title!.trim() : tab.title,
      faviconUrl: faviconUrl,
      clearFaviconUrl: clearFaviconUrl,
    );

    final updatedTabs = [...state.tabs]..[index] = updatedTab;

    emit(state.copyWith(tabs: updatedTabs));
  }

  void goToHome() {
    emit(
      state.copyWith(
        currentPage: BrowserPage.home,
      ),
    );
  }
}
