import 'package:vydora/features/videos/presentation/utils/video_sorter.dart';

extension VideoSortOptionLabels on VideoSortOption {
  String get sortLabel => switch (this) {
    VideoSortOption.dateAddedNewest => 'Date added (newest first)',
    VideoSortOption.dateAddedOldest => 'Date added (oldest first)',
    VideoSortOption.nameAscending => 'Name (A–Z)',
    VideoSortOption.nameDescending => 'Name (Z–A)',
    VideoSortOption.fileSizeLargest => 'File size (largest first)',
    VideoSortOption.fileSizeSmallest => 'File size (smallest first)',
  };
}
