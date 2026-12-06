class PhotoItem {
  const PhotoItem({
    required this.id,
    required this.imageUrl,
    required this.capturedAt,
  });

  final String id;
  final String imageUrl;
  final DateTime capturedAt;
}
