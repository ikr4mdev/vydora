import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/core/widgets/app_card.dart';
import 'package:vydora/features/videos/domain/entities/video_item.dart';
import 'package:vydora/features/videos/presentation/enum/video_actions.dart';
import 'package:vydora/features/videos/presentation/utils/video_sorter.dart';

class VideoListItem extends StatelessWidget {
  const VideoListItem({
    super.key,
    required this.video,
    required this.isSelectionMode,
    required this.isSelected,
    required this.onTap,
    required this.onActionSelected,
  });

  final VideoItem video;
  final bool isSelectionMode;
  final bool isSelected;
  final VoidCallback onTap;
  final ValueChanged<VideoAction> onActionSelected;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      backgroundColor: isSelected
          ? AppColorScheme.surfaceContainerHighest
          : AppColorScheme.background,
      borderRadius: BorderRadius.circular(0),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md + 2,
        vertical: 12,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          onTap: onTap,
          child: Row(
            children: [
              _Thumbnail(video: video, isSelected: isSelected),
              const SizedBox(width: AppSpacing.xs),
              _VideoInfo(video: video),
              if (!isSelectionMode)
                _OptionsButton(
                  onActionSelected: onActionSelected,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({
    required this.video,
    required this.isSelected,
  });

  final VideoItem video;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 112,
      child: ClipRRect(
        borderRadius: AppRadius.sm,
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _ThumbnailImage(thumbnailPath: video.thumbnailPath),
              if (isSelected) const _SelectedOverlay(),
              Positioned(
                right: AppSpacing.xs,
                bottom: AppSpacing.xs,
                child: _DurationPill(duration: video.duration),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThumbnailImage extends StatelessWidget {
  const _ThumbnailImage({required this.thumbnailPath});

  final String? thumbnailPath;

  @override
  Widget build(BuildContext context) {
    final path = thumbnailPath;

    if (path == null || path.isEmpty) {
      return const _ThumbnailPlaceholder();
    }

    return CachedNetworkImage(
      imageUrl: path,
      fit: BoxFit.cover,
      fadeInDuration: const Duration(milliseconds: 200),
      placeholder: (context, url) => const _ThumbnailPlaceholder(),
      errorWidget: (context, url, error) => const _ThumbnailPlaceholder(),
    );
  }
}

class _ThumbnailPlaceholder extends StatelessWidget {
  const _ThumbnailPlaceholder();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColorScheme.surfaceContainerHigh,
      child: Center(
        child: Icon(
          Icons.broken_image_outlined,
          size: AppSizes.iconMedium,
          color: AppColorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _SelectedOverlay extends StatelessWidget {
  const _SelectedOverlay();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColorScheme.background.withValues(alpha: 0.5),
      child: Center(
        child: Icon(
          Icons.check_circle,
          color: AppColorScheme.primary,
        ),
      ),
    );
  }
}

class _VideoInfo extends StatelessWidget {
  const _VideoInfo({required this.video});

  final VideoItem video;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              video.fileName,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              _formatDate(video.dateAdded),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: AppTypography.secondary.copyWith(
                color: AppColorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final d = date.toLocal();

    return '${d.day.toString().padLeft(2, '0')}/'
        '${d.month.toString().padLeft(2, '0')}/'
        '${d.year}';
  }
}

class _DurationPill extends StatelessWidget {
  const _DurationPill({required this.duration});

  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: AppRadius.xsm,
      ),
      child: Text(
        formatDuration(duration),
        maxLines: 1,
        style: AppTypography.secondary.copyWith(color: Colors.white),
      ),
    );
  }
}

class _OptionsButton extends StatelessWidget {
  const _OptionsButton({required this.onActionSelected});

  final ValueChanged<VideoAction> onActionSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<VideoAction>(
      tooltip: 'Video actions',
      icon: Icon(
        Icons.more_vert,
        size: AppSizes.iconMedium,
        color: AppColorScheme.onSurfaceVariant,
      ),
      constraints: const BoxConstraints(
        minWidth: AppSizes.minimumTouchTarget,
        minHeight: AppSizes.minimumTouchTarget,
      ),
      onSelected: onActionSelected,
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: VideoAction.rename,
          child: Text('Rename'),
        ),
        const PopupMenuItem(
          value: VideoAction.export,
          child: Text('Export'),
        ),
        const PopupMenuItem(
          value: VideoAction.addToAlbum,
          child: Text('Add to Album'),
        ),
        const PopupMenuItem(
          value: VideoAction.delete,
          child: Text('Delete'),
        ),
      ],
    );
  }
}
