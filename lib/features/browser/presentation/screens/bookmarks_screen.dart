import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/features/browser/presentation/widgets/bookmarks/bookmarks_header.dart';
import 'package:vydora/features/browser/presentation/widgets/bookmarks/bookmarks_list.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.screenHorizontalPadding,
      child: Column(
        children: [
          const BookmarksHeader(),
          const SizedBox(
            height: AppSpacing.lg,
          ),
          BookmarksList(),
        ],
      ),
    );
  }
}
