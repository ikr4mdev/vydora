import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_button.dart';
import 'package:vydora/core/widgets/app_text_field.dart';
import 'package:vydora/features/browser/presentation/bloc/bookmarks/bookmarks_cubit.dart';
import 'package:vydora/features/browser/presentation/models/browser_bookmark.dart';
import 'package:vydora/features/browser/presentation/utils/bookmark_url_validator.dart';

class BookmarkFormSheet extends StatefulWidget {
  const BookmarkFormSheet({super.key, this.bookmark});

  final BrowserBookmark? bookmark;

  static Future<void> show(BuildContext context, {BrowserBookmark? bookmark}) {
    final bookmarksCubit = context.read<BookmarksCubit>();
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColorScheme.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.xl,
      ),
      builder: (_) => BlocProvider.value(
        value: bookmarksCubit,
        child: bookmark == null
            ? const BookmarkFormSheet()
            : BookmarkFormSheet(bookmark: bookmark),
      ),
    );
  }

  @override
  State<BookmarkFormSheet> createState() => _BookmarkFormSheetState();
}

class _BookmarkFormSheetState extends State<BookmarkFormSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _urlController;
  String? _nameError;
  String? _urlError;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.bookmark?.title ?? '',
    );
    _urlController = TextEditingController(
      text: widget.bookmark?.url ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  bool _validate() {
    final name = _nameController.text.trim();
    final nameError = name.isEmpty ? 'Please enter a bookmark name.' : null;
    final urlError = BookmarkUrlValidator.validate(_urlController.text);

    setState(() {
      _nameError = nameError;
      _urlError = urlError;
    });

    return nameError == null && urlError == null;
  }

  void _saveBookmark() {
    if (!_validate()) return;

    final name = _nameController.text.trim();
    final normalizedUrl = BookmarkUrlValidator.normalize(_urlController.text);
    if (normalizedUrl == null) return;

    final cubit = context.read<BookmarksCubit>();

    final alreadyExists = cubit.state.bookmarks.any(
      (b) => b.url == normalizedUrl && b.url != widget.bookmark?.url,
    );

    if (alreadyExists) {
      setState(() {
        _urlError = 'This URL is already bookmarked.';
      });
      return;
    }

    if (widget.bookmark == null) {
      final newBookmark = BrowserBookmark(
        title: name,
        url: normalizedUrl,
      );
      cubit.addBookmark(newBookmark);
    } else {
      final existing = widget.bookmark!;
      final updatedBookmark = BrowserBookmark(
        title: name,
        url: normalizedUrl,
        faviconUrl: existing.faviconUrl,
      );
      debugPrint('Editing: ${existing.url}');
      debugPrint('New title: $name');
      debugPrint('New URL: $normalizedUrl');

      cubit.updateBookmark(existing.url, updatedBookmark);
    }

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEditMode = widget.bookmark != null;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          top: AppSpacing.lg,
          bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColorScheme.outlineVariant,
                  borderRadius: AppRadius.full,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Heading
            Text(
              isEditMode ? 'Edit Bookmark' : 'Add Bookmark',
              style: AppTypography.headingMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xl),

            AppTextField(
              label: 'Bookmark name',
              hint: 'e.g. YouTube',
              controller: _nameController,
              prefixIcon: PhosphorIconsRegular.bookmarkSimple,
              errorText: _nameError,
            ),
            const SizedBox(height: AppSpacing.md),

            AppTextField(
              label: 'Website URL',
              hint: 'https://example.com',
              controller: _urlController,
              prefixIcon: PhosphorIconsRegular.link,
              keyboardType: TextInputType.url,
              errorText: _urlError,
            ),
            const SizedBox(height: AppSpacing.xl),

            AppButton(
              label: isEditMode ? 'Save Changes' : 'Save Bookmark',
              onPressed: _saveBookmark,
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: 'Cancel',
              backgroundColor: AppColorScheme.background,
              foregroundColor: AppColorScheme.onSurface,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
