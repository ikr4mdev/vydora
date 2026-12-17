import 'package:flutter_test/flutter_test.dart';
import 'package:vydora/features/videos/domain/entities/video_item.dart';
import 'package:vydora/features/videos/presentation/utils/video_sorter.dart';

void main() {
  final videos = [
    VideoItem(
      id: '3',
      fileName: 'Ocean.mp4',
      filePath: '/videos/ocean.mp4',
      fileSize: 300,
      duration: const Duration(minutes: 3),
      dateAdded: DateTime(2026, 12, 3),
    ),
    VideoItem(
      id: '1',
      fileName: 'Apple.mp4',
      filePath: '/videos/apple.mp4',
      fileSize: 100,
      duration: const Duration(minutes: 1),
      dateAdded: DateTime(2026, 12, 1),
    ),
    VideoItem(
      id: '2',
      fileName: 'Mountain.mp4',
      filePath: '/videos/mountain.mp4',
      fileSize: 200,
      duration: const Duration(minutes: 2),
      dateAdded: DateTime(2026, 12, 2),
    ),
  ];

  group('VideoSorter', () {
    test('sorts videos by newest date first', () {
      final result = VideoSorter.sort(
        videos,
        VideoSortOption.dateAddedNewest,
      );

      expect(result.map((video) => video.id).toList(), ['3', '2', '1']);
    });

    test('sorts videos by oldest date first', () {
      final result = VideoSorter.sort(
        videos,
        VideoSortOption.dateAddedOldest,
      );

      expect(result.map((video) => video.id).toList(), ['1', '2', '3']);
    });

    test('sorts video names alphabetically', () {
      final result = VideoSorter.sort(
        videos,
        VideoSortOption.nameAscending,
      );

      expect(result.map((video) => video.fileName).toList(), [
        'Apple.mp4',
        'Mountain.mp4',
        'Ocean.mp4',
      ]);
    });

    test('sorts video names in reverse alphabetical order', () {
      final result = VideoSorter.sort(
        videos,
        VideoSortOption.nameDescending,
      );

      expect(result.map((video) => video.fileName).toList(), [
        'Ocean.mp4',
        'Mountain.mp4',
        'Apple.mp4',
      ]);
    });

    test('sorts videos by largest file size first', () {
      final result = VideoSorter.sort(
        videos,
        VideoSortOption.fileSizeLargest,
      );

      expect(result.map((video) => video.fileSize).toList(), [300, 200, 100]);
    });

    test('sorts videos by smallest file size first', () {
      final result = VideoSorter.sort(
        videos,
        VideoSortOption.fileSizeSmallest,
      );

      expect(result.map((video) => video.fileSize).toList(), [100, 200, 300]);
    });

    test('does not modify the original list', () {
      final originalOrder = videos.map((video) => video.id).toList();

      VideoSorter.sort(videos, VideoSortOption.dateAddedNewest);

      expect(videos.map((video) => video.id).toList(), originalOrder);
    });

    test('returns a new list instance', () {
      final result = VideoSorter.sort(
        videos,
        VideoSortOption.dateAddedNewest,
      );

      expect(identical(result, videos), isFalse);
    });

    test('returns an empty list when input is empty', () {
      final result = VideoSorter.sort(
        [],
        VideoSortOption.dateAddedNewest,
      );

      expect(result, isEmpty);
    });
  });
}
