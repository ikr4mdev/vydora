import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/core/widgets/app_divider.dart';
import 'package:vydora/features/photos/data/mock/photos_mock_data.dart';
import 'package:vydora/features/photos/domain/entities/photo_item.dart';
import 'package:vydora/features/photos/presentation/screens/photo_viewer_screen.dart';
import 'package:vydora/features/photos/presentation/utils/photo_timeline_grouper.dart';
import 'package:vydora/features/photos/presentation/widgets/empty_container.dart';
import 'package:vydora/features/photos/presentation/widgets/photo_date_section.dart';
import 'package:vydora/features/photos/presentation/widgets/photo_grid.dart';
import 'package:vydora/features/photos/presentation/widgets/photo_selection_bar.dart';
import 'package:vydora/features/photos/presentation/widgets/photos_header.dart';

class PhotosScreen extends StatefulWidget {
  const PhotosScreen({super.key});

  @override
  State<PhotosScreen> createState() => _PhotosScreenState();
}

class _PhotosScreenState extends State<PhotosScreen> {
  bool _isSelectionMode = false;

  final Set<String> _selectedPhotoIds = <String>{};

  void _toggleSelectionMode() {
    setState(() {
      _isSelectionMode = !_isSelectionMode;

      if (!_isSelectionMode) {
        _selectedPhotoIds.clear();
      }
    });
  }

  void _togglePhoto(String photoId) {
    setState(() {
      if (!_selectedPhotoIds.add(photoId)) {
        _selectedPhotoIds.remove(photoId);
      }
    });
  }

  void _openPhoto(PhotoItem photo) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PhotoViewerScreen(
          photo: photo,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final groups = PhotoTimelineGrouper.group(
      PhotosMockData.photos,
    );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenHorizontalPadding,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: PhotosHeader(
                      isSelectionMode: _isSelectionMode,
                      onBackPressed: () {},
                      onSelectPressed: _toggleSelectionMode,
                      onImportPressed: () {},
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: AppDivider(
                      color: AppColorScheme.outlineVariant,
                      thickness: 0.5,
                    ),
                  ),

                  if (groups.isEmpty) ...[
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: const EmptyContainer(),
                    ),
                  ],

                  for (var index = 0; index < groups.length; index++) ...[
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: index == 0 ? 0 : AppSpacing.xl,
                          bottom: AppSpacing.md,
                        ),
                        child: PhotoDateSection(
                          title: groups[index].title,
                          itemCount: groups[index].photos.length,
                        ),
                      ),
                    ),
                    PhotoGrid(
                      photos: groups[index].photos,
                      isSelectionMode: _isSelectionMode,
                      selectedIds: _selectedPhotoIds,
                      onToggle: _togglePhoto,
                      onPhotoTap: _openPhoto,
                    ),
                  ],
                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppSpacing.lg),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: _selectedPhotoIds.isNotEmpty
          ? SafeArea(
              top: false,
              child: PhotoSelectionBar(
                selectedCount: _selectedPhotoIds.length,
              ),
            )
          : null,
    );
  }
}
