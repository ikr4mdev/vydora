import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_cubit.dart';
import 'package:vydora/features/browser/presentation/bloc/browser/browser_cubit.dart';
import 'package:vydora/features/browser/presentation/managers/browser_web_view_manager.dart';
import 'package:vydora/features/browser/presentation/screens/browser_screen.dart';

class BrowserFlow extends StatelessWidget {
  const BrowserFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<BrowserWebViewManager>(
      create: (_) => BrowserWebViewManager(),
      dispose: (manager) => manager.disposeAll(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider<BrowserCubit>(
            create: (_) => GetIt.instance<BrowserCubit>(),
          ),
          BlocProvider<BookmarksCubit>.value(
            value: GetIt.instance<BookmarksCubit>(),
          ),
        ],
        child: const BrowserScreen(),
      ),
    );
  }
}
