import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vydora/features/browser/presentation/bloc/browser/browser_cubit.dart';
import 'package:vydora/features/browser/presentation/bloc/browser/browser_state.dart';
import 'package:vydora/features/browser/presentation/screens/bookmarks_screen.dart';
import 'package:vydora/features/browser/presentation/screens/browser_web_view.dart';
import 'package:vydora/features/browser/presentation/utils/browser_url_resolver.dart';
import 'package:vydora/features/browser/presentation/widgets/browser_home/browser_home_content.dart';
import 'package:vydora/features/browser/presentation/widgets/shared/browser_bottom_toolbar.dart';
import 'package:vydora/features/browser/presentation/widgets/shared/browser_header.dart';
import 'package:vydora/features/browser/presentation/managers/browser_web_view_manager.dart';

class BrowserScreen extends StatefulWidget {
  const BrowserScreen({super.key});

  @override
  State<BrowserScreen> createState() => _BrowserScreenState();
}

class _BrowserScreenState extends State<BrowserScreen> {
  final PageController _pageController = PageController(initialPage: 0);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<BrowserCubit, BrowserState>(
          listenWhen: (previous, current) =>
              previous.currentPage != current.currentPage,
          listener: (context, state) {
            final targetPage = switch (state.currentPage) {
              BrowserPage.bookmarks => 0,
              BrowserPage.web => 1,
              BrowserPage.home => 2,
            };

            if (!_pageController.hasClients) return;

            _pageController.animateToPage(
              targetPage,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
        ),

        BlocListener<BrowserCubit, BrowserState>(
          listenWhen: (previous, current) =>
              previous.activeTabId == current.activeTabId &&
              previous.activeTab?.url != current.activeTab?.url &&
              current.activeTab != null,
          listener: (context, state) async {
            final tab = state.activeTab;
            if (tab == null) return;

            final manager = context.read<BrowserWebViewManager>();
            final controller = manager.getController(tab.id);

            if (controller == null) return;

            final currentWebUrl = await controller.getUrl();
            if (currentWebUrl?.toString() == tab.url) return;

            await manager.loadUrl(tab.id, WebUri(tab.url));
          },
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              BlocBuilder<BrowserCubit, BrowserState>(
                buildWhen: (previous, current) =>
                    previous.currentPage != current.currentPage,
                builder: (context, state) {
                  if (state.currentPage == BrowserPage.home) {
                    return const SizedBox.shrink();
                  }

                  return BrowserHeader(
                    onAddressSubmitted: (value) {
                      context.read<BrowserCubit>().openWebsite(
                        BrowserUrlResolver.resolve(value).toString(),
                      );
                    },
                  );
                },
              ),

              Expanded(
                child: PageView(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _pageController,
                  children: const [
                    BookmarksScreen(),
                    BrowserWebView(),
                    BrowserHomeContent(),
                  ],
                ),
              ),
              const BrowserBottomToolbar(),
            ],
          ),
        ),
      ),
    );
  }
}
