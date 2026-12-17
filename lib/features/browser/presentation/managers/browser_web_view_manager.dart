import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class BrowserWebViewManager {
  final Map<String, InAppWebViewKeepAlive> _keepAlives = {};
  final Map<String, InAppWebViewController> _controllers = {};

  InAppWebViewKeepAlive getOrCreateKeepAlive(String tabId) {
    return _keepAlives.putIfAbsent(
      tabId,
      () => InAppWebViewKeepAlive(),
    );
  }

  void registerController(
    String tabId,
    InAppWebViewController controller,
  ) {
    _controllers[tabId] = controller;
  }

  InAppWebViewController? getController(String tabId) {
    return _controllers[tabId];
  }

  Future<void> loadUrl(String tabId, WebUri url) async {
    final controller = _controllers[tabId];
    if (controller == null) return;

    await controller.loadUrl(urlRequest: URLRequest(url: url));
  }

  Future<bool> canGoBack(String tabId) async {
    final controller = getController(tabId);

    if (controller == null) return false;

    return controller.canGoBack();
  }

  Future<bool> canGoForward(String tabId) async {
    final controller = getController(tabId);

    if (controller == null) return false;

    return controller.canGoForward();
  }

  Future<void> removeTab(String tabId) async {
    _controllers.remove(tabId);
    final keepAlive = _keepAlives.remove(tabId);

    if (keepAlive != null) {
      await InAppWebViewController.disposeKeepAlive(keepAlive);
    }
  }

  Future<void> disposeAll() async {
    final tabIds = _keepAlives.keys.toList();

    for (final tabId in tabIds) {
      await removeTab(tabId);
    }
  }
}
