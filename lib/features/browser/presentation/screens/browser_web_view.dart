import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:vydora/features/browser/presentation/bloc/browser/browser_cubit.dart';
import 'package:vydora/features/browser/presentation/bloc/browser/browser_state.dart';
import 'package:vydora/features/browser/presentation/managers/browser_web_view_manager.dart';

class BrowserWebView extends StatefulWidget {
  const BrowserWebView({super.key});

  @override
  State<BrowserWebView> createState() => _BrowserWebViewState();
}

class _BrowserWebViewState extends State<BrowserWebView> {
  Future<void> _updateNavigationState(
    InAppWebViewController controller,
    String tabId,
  ) async {
    final canGoBack = await controller.canGoBack();

    if (!mounted) return;

    final canGoForward = await controller.canGoForward();

    if (!mounted) return;

    context.read<BrowserCubit>().updateNavigationState(
      tabId: tabId,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BrowserCubit, BrowserState>(
      buildWhen: (previous, current) =>
          previous.activeTabId != current.activeTabId ||
          previous.activeTab?.url != current.activeTab?.url,
      builder: (context, state) {
        final activeTab = state.activeTab;

        if (activeTab == null || activeTab.url.isEmpty) {
          return const SizedBox.shrink();
        }

        final manager = context.read<BrowserWebViewManager>();
        final keepAlive = manager.getOrCreateKeepAlive(activeTab.id);

        return InAppWebView(
          key: ValueKey(activeTab.id),
          keepAlive: keepAlive,
          initialUrlRequest: URLRequest(
            url: WebUri(activeTab.url),
          ),
          initialSettings: InAppWebViewSettings(javaScriptEnabled: true),
          onWebViewCreated: (controller) {
            manager.registerController(activeTab.id, controller);
          },
          onLoadStop: (controller, url) async {
            final cubit = context.read<BrowserCubit>();

            await _updateNavigationState(controller, activeTab.id);
            final favicons = await controller.getFavicons();

            if (favicons.isEmpty) return;

            final faviconUrl = favicons.first.url.toString();
            if (faviconUrl.isEmpty) return;

            if (!mounted) return;

            cubit.updateCurrentTabInfo(
              tabId: activeTab.id,
              faviconUrl: faviconUrl,
            );
          },
          onUpdateVisitedHistory: (controller, url, isReload) async {
            context.read<BrowserCubit>().updateCurrentTabInfo(
              tabId: activeTab.id,
              url: url?.toString(),
            );
            await _updateNavigationState(controller, activeTab.id);
          },
          onTitleChanged: (controller, title) {
            context.read<BrowserCubit>().updateCurrentTabInfo(
              tabId: activeTab.id,
              title: title,
            );
          },
        );
      },
    );
  }
}
