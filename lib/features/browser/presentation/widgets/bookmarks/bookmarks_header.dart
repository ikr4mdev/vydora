import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_icon_button.dart';
import 'package:vydora/core/widgets/app_text_field.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_cubit.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_state.dart';
import 'package:vydora/features/browser/presentation/utils/constants/bookmarks_constants.dart';
import 'package:vydora/features/browser/presentation/widgets/bookmark_form/bookmark_form_sheet.dart';

class BookmarksHeader extends StatefulWidget {
  const BookmarksHeader({super.key, this.onBackPressed, this.onAddPressed});

  final VoidCallback? onBackPressed;
  final VoidCallback? onAddPressed;

  @override
  State<BookmarksHeader> createState() => _BookmarksHeaderState();
}

class _BookmarksHeaderState extends State<BookmarksHeader> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _controller.clear();
    context.read<BookmarksCubit>().searchBookmarks('');
  }

  void _syncController(String query) {
    if (_controller.text == query) return;
    _controller.value = TextEditingValue(
      text: query,
      selection: TextSelection.collapsed(offset: query.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppIconButton(
              icon: BookmarksIcons.backIcon,
              size: AppSizes.iconLarge,
              onPressed: widget.onBackPressed,
              tooltip: "Back",
            ),
            const SizedBox(
              width: AppSpacing.sm,
            ),
            Expanded(
              child: Text(
                BookmarksConstants.title,
                style: AppTypography.headingMedium,
              ),
            ),
            AppIconButton(
              icon: BookmarksIcons.addIcon,
              tooltip: "Add bookmark",
              size: AppSizes.iconLarge,
              foregroundColor: AppColorScheme.actionAccent,
              onPressed: () {
                BookmarkFormSheet.show(context);
              },
            ),
          ],
        ),
        const SizedBox(
          height: AppSpacing.lg,
        ),

        BlocConsumer<BookmarksCubit, BookmarksState>(
          buildWhen: (previous, current) =>
              previous.searchQuery != current.searchQuery,
          listenWhen: (previous, current) =>
              previous.searchQuery != current.searchQuery,
          listener: (context, state) {
            _syncController(state.searchQuery);
          },
          builder: (context, state) {
            final hasQuery = state.searchQuery.isNotEmpty;

            return SizedBox(
              height: AppSizes.buttonHeight,
              child: AppTextField(
                controller: _controller,
                onChanged: (value) =>
                    context.read<BookmarksCubit>().searchBookmarks(value),
                hint: BookmarksConstants.searchHint,
                prefixIcon: BookmarksIcons.searchIcon,
                suffixIcon: hasQuery ? BookmarksIcons.clear : null,
                onSuffixIconPressed: hasQuery ? _clearSearch : null,
              ),
            );
          },
        ),
      ],
    );
  }
}
