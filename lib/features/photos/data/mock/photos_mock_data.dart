import 'package:vydora/features/photos/domain/entities/photo_item.dart';

abstract final class PhotosMockData {
  static final List<PhotoItem> photos = List.unmodifiable([
    PhotoItem(
      id: 'photo_001',
      imageUrl: 'https://images.unsplash.com/photo-1470770841072-f978cf4d019e',
      capturedAt: DateTime.now(),
    ),
    PhotoItem(
      id: 'photo_002',
      imageUrl: 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee',
      capturedAt: DateTime.now(),
    ),
    PhotoItem(
      id: 'photo_003',
      imageUrl: 'https://images.unsplash.com/photo-1470252649378-9c29740c9fa',
      capturedAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    PhotoItem(
      id: 'photo_004',
      imageUrl: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470',
      capturedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    PhotoItem(
      id: 'photo_005',
      imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e',
      capturedAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
    ),
    PhotoItem(
      id: 'photo_006',
      imageUrl: 'https://images.unsplash.com/photo-1472214103451-9374bd1c798e',
      capturedAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    PhotoItem(
      id: 'photo_007',
      imageUrl: 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b',
      capturedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ]);
}
