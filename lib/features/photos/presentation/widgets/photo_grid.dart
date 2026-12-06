import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/features/photos/domain/entities/photo_item.dart';

class PhotoGrid extends StatelessWidget {
  const PhotoGrid({
    super.key,
    required this.photos,
    required this.selectedIds,
    required this.onToggle,
    this.onPhotoTap,
    this.isSelectionMode = false,
  });

  final List<PhotoItem> photos;
  final Set<String> selectedIds;
  final ValueChanged<String> onToggle;
  final ValueChanged<PhotoItem>? onPhotoTap;
  final bool isSelectionMode;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: AppSpacing.md,
          crossAxisSpacing: AppSpacing.md,
          childAspectRatio: 1,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final photo = photos[index];
            final isSelected = selectedIds.contains(photo.id);

            return GestureDetector(
              onTap: () {
                if (isSelectionMode) {
                  onToggle(photo.id);
                } else {
                  onPhotoTap?.call(photo);
                }
              },
              child: ClipRRect(
                borderRadius: AppRadius.sm,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: photo.imageUrl,
                      fit: BoxFit.cover,
                      fadeInDuration: const Duration(milliseconds: 200),
                      placeholder: (context, url) => const _PhotoPlaceholder(),
                      errorWidget: (context, url, error) => const _PhotoError(),
                    ),

                    // Selection tint overlay
                    if (isSelected)
                      ColoredBox(
                        color: AppColorScheme.actionAccent.withValues(
                          alpha: 0.2,
                        ),
                      ),

                    // Selection border (painted on top, non-interactive)
                    IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: AppRadius.sm,
                          border: Border.all(
                            width: 2,
                            color: isSelected
                                ? AppColorScheme.actionAccent
                                : Colors.transparent,
                          ),
                        ),
                      ),
                    ),

                    // Checkmark badge
                    if (isSelected)
                      Positioned(
                        top: 5,
                        right: 5,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.6,
                            ),
                            border: Border.all(
                              width: 1,
                              color: AppColorScheme.actionAccent,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check,
                            size: AppSizes.iconMedium,
                            color: AppColorScheme.actionAccent,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
          childCount: photos.length,
        ),
      ),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColorScheme.surfaceContainer,
      child: Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              AppColorScheme.actionAccent.withValues(alpha: 0.6),
            ),
          ),
        ),
      ),
    );
  }
}

class _PhotoError extends StatelessWidget {
  const _PhotoError();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColorScheme.surfaceContainer,
      child: Center(
        child: Icon(
          Icons.broken_image_outlined,
          size: AppSizes.iconXLarge,
          color: AppColorScheme.error,
        ),
      ),
    );
  }
}
