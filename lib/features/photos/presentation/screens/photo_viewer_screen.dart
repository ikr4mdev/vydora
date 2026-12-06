import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_icon_button.dart';
import 'package:vydora/features/photos/domain/entities/photo_item.dart';

enum PhotoAction { rename, export, delete }

class PhotoViewerScreen extends StatelessWidget {
  const PhotoViewerScreen({super.key, required this.photo});

  final PhotoItem photo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: InteractiveViewer(
                child: SizedBox.expand(
                  child: CachedNetworkImage(
                    imageUrl: photo.imageUrl,
                    fit: BoxFit.contain,
                    fadeInDuration: const Duration(milliseconds: 200),
                    placeholder: (context, url) => const _PhotoPlaceholder(),
                    errorWidget: (context, url, error) => const _PhotoError(),
                  ),
                ),
              ),
            ),

            Positioned(
              top: AppSpacing.md,
              left: AppSpacing.md,
              child: AppIconButton(
                icon: Icons.arrow_back,
                size: AppSizes.iconLarge,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),

            Positioned(
              top: AppSpacing.md,
              right: AppSpacing.md,
              child: PopupMenuButton<PhotoAction>(
                icon: Icon(Icons.more_vert),
                iconSize: AppSizes.iconLarge,
                tooltip: "Photo actions",
                onSelected: (PhotoAction value) {},
                itemBuilder: (BuildContext context) =>
                    <PopupMenuEntry<PhotoAction>>[
                      const PopupMenuItem<PhotoAction>(
                        value: PhotoAction.rename,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.edit,
                              size: AppSizes.iconSmall,
                            ),
                            SizedBox(
                              width: AppSpacing.sm,
                            ),
                            Text(
                              'Rename',
                              style: AppTypography.button,
                            ),
                          ],
                        ),
                      ),
                      const PopupMenuItem<PhotoAction>(
                        value: PhotoAction.export,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.download,
                              size: AppSizes.iconSmall,
                            ),
                            SizedBox(
                              width: AppSpacing.sm,
                            ),
                            Text(
                              'Export',
                              style: AppTypography.button,
                            ),
                          ],
                        ),
                      ),
                      PopupMenuItem<PhotoAction>(
                        value: PhotoAction.delete,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.delete,
                              size: AppSizes.iconSmall,
                              color: AppColorScheme.error,
                            ),
                            SizedBox(
                              width: AppSpacing.sm,
                            ),
                            Text(
                              'Delete',
                              style: AppTypography.button.copyWith(
                                color: AppColorScheme.error,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
              ),
            ),
          ],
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
    return Center(
      child: Icon(
        Icons.broken_image,
        size: AppSizes.iconXLarge + 20,
        color: AppColorScheme.error,
      ),
    );
  }
}
