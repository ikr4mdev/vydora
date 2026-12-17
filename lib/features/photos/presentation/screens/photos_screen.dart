import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/core/widgets/app_empty_state.dart';
import 'package:vydora/core/widgets/app_media_header.dart';
import 'package:vydora/core/widgets/app_media_selection_bar.dart';
import 'package:vydora/features/photos/data/mock/photos_mock_data.dart';
import 'package:vydora/features/photos/domain/entities/photo_item.dart';
import 'package:vydora/features/photos/presentation/screens/photo_viewer_screen.dart';
import 'package:vydora/features/photos/presentation/utils/photo_timeline_grouper.dart';
import 'package:vydora/features/photos/presentation/widgets/photo_date_section.dart';
import 'package:vydora/features/photos/presentation/widgets/photo_grid.dart';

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
                    child: AppMediaHeader(
                      title: 'Photos',
                      selectedCount: _selectedPhotoIds.length,
                      isSelectionMode: _isSelectionMode,
                      canSelect: true,
                      onBackPressed: () {},
                      onSelectPressed: _toggleSelectionMode,
                      onImportPressed: () {},
                    ),
                  ),

                  if (groups.isEmpty) ...[
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: AppEmptyState(
                        icon: Icons.videocam,
                        title: "No videos yet",
                        description: "Imported videos will be encrypted locally and appear here.",
                        actionLabel: "Import Video",
                        onActionPressed: () {},
                      ),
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
          ? AppMediaSelectionBar(
              onExportPressed: () {},
              onAddToAlbumPressed: () {},
              onDeletePressed: () {},
            )
          : null,
    );
  }
}
