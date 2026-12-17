import 'package:vydora/features/videos/domain/entities/video_item.dart';

enum VideoSortOption {
  dateAddedNewest,
  dateAddedOldest,
  nameAscending,
  nameDescending,
  fileSizeLargest,
  fileSizeSmallest,
}

class VideoSorter {
  static List<VideoItem> sort(
    List<VideoItem> videos,
    VideoSortOption option,
  ) {
    final sorted = List<VideoItem>.from(videos);

    switch (option) {
      case VideoSortOption.dateAddedNewest:
        sorted.sort((a, b) => b.dateAdded.compareTo(a.dateAdded));
        break;
      case VideoSortOption.dateAddedOldest:
        sorted.sort((a, b) => a.dateAdded.compareTo(b.dateAdded));
        break;
      case VideoSortOption.nameAscending:
        sorted.sort((a, b) => a.fileName.compareTo(b.fileName));
        break;
      case VideoSortOption.nameDescending:
        sorted.sort((a, b) => b.fileName.compareTo(a.fileName));
        break;
      case VideoSortOption.fileSizeLargest:
        sorted.sort((a, b) => b.fileSize.compareTo(a.fileSize));
        break;
      case VideoSortOption.fileSizeSmallest:
        sorted.sort((a, b) => a.fileSize.compareTo(b.fileSize));
        break;
    }

    return sorted;
  }
}

String formatDuration(Duration duration) {
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}
