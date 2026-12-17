class VideoItem {
  final String id;
  final String fileName;
  final String filePath;
  final int fileSize;
  final String? thumbnailPath;
  final Duration duration;
  final DateTime dateAdded;
  final DateTime? capturedAt;

  const VideoItem({
    required this.id,
    required this.fileName,
    required this.filePath,
    required this.fileSize,
    this.thumbnailPath,
    required this.duration,
    required this.dateAdded,
    this.capturedAt,
  });
}
