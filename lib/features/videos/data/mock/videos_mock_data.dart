import 'package:vydora/features/videos/domain/entities/video_item.dart';

abstract final class VideosMockData {
  static final List<VideoItem> videos = List.unmodifiable([
    VideoItem(
      id: 'video-001',
      fileName: 'Highland_Pass_Flight_4K.mov',
      filePath: '/data/user/0/com.vydora/files/test_media/test_video.mp4',
      fileSize: 157286400,
      thumbnailPath:
          'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=640',
      duration: const Duration(minutes: 4, seconds: 18),
      dateAdded: DateTime.now().subtract(const Duration(hours: 2)),
      capturedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    VideoItem(
      id: 'video-002',
      fileName: 'City_Night_Drive.mp4',
      filePath: '/mock/videos/city_night_drive.mp4',
      fileSize: 94371840,
      thumbnailPath:
          'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=640',
      duration: const Duration(minutes: 2, seconds: 45),
      dateAdded: DateTime.now().subtract(const Duration(hours: 5)),
      capturedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    VideoItem(
      id: 'video-003',
      fileName: 'Ocean_Waves_4K.mp4',
      filePath: '/mock/videos/ocean_waves_4k.mp4',
      fileSize: 251658240,
      thumbnailPath:
          'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=640',
      duration: const Duration(minutes: 8, seconds: 12),
      dateAdded: DateTime.now().subtract(const Duration(days: 1)),
      capturedAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    VideoItem(
      id: 'video-004',
      fileName: 'Mountain_Sunset.mp4',
      filePath: '/mock/videos/mountain_sunset.mp4',
      fileSize: 73400320,
      thumbnailPath:
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=640',
      duration: const Duration(minutes: 1, seconds: 36),
      dateAdded: DateTime.now().subtract(const Duration(days: 3)),
      capturedAt: null,
    ),
    VideoItem(
      id: 'video-005',
      fileName: 'Forest_Walk.mp4',
      filePath: '/mock/videos/forest_walk.mp4',
      fileSize: 125829120,
      thumbnailPath:
          'https://images.unsplash.com/photo-1448375240586-882707db888b?w=640',
      duration: const Duration(minutes: 5, seconds: 20),
      dateAdded: DateTime.now().subtract(const Duration(days: 5)),
      capturedAt: DateTime.now().subtract(const Duration(days: 6)),
    ),
    VideoItem(
      id: 'video-006',
      fileName: 'Desert_Road.mp4',
      filePath: '/mock/videos/desert_road.mp4',
      fileSize: 52428800,
      thumbnailPath: null,
      duration: const Duration(seconds: 58),
      dateAdded: DateTime.now().subtract(const Duration(days: 7)),
      capturedAt: null,
    ),
    VideoItem(
      id: 'video-007',
      fileName: 'Waterfall_Adventure.mp4',
      filePath: '/mock/videos/waterfall_adventure.mp4',
      fileSize: 188743680,
      thumbnailPath:
          'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?w=640',
      duration: const Duration(minutes: 3, seconds: 42),
      dateAdded: DateTime.now().subtract(const Duration(days: 12)),
      capturedAt: DateTime.now().subtract(const Duration(days: 14)),
    ),
  ]);
}
