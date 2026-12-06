import 'package:flutter_test/flutter_test.dart';
import 'package:vydora/features/photos/domain/entities/photo_item.dart';
import 'package:vydora/features/photos/presentation/utils/photo_timeline_grouper.dart';

void main() {
  group('PhotoTimelineGrouper', () {
    final now = DateTime(2026, 12, 5, 14, 30);

    final photos = [
      PhotoItem(
        id: 'photo_001',
        imageUrl: 'image_001',
        capturedAt: DateTime(2026, 12, 5, 10),
      ),
      PhotoItem(
        id: 'photo_002',
        imageUrl: 'image_002',
        capturedAt: DateTime(2026, 12, 4, 18),
      ),
      PhotoItem(
        id: 'photo_003',
        imageUrl: 'image_003',
        capturedAt: DateTime(2026, 12, 3, 12),
      ),
      PhotoItem(
        id: 'photo_004',
        imageUrl: 'image_004',
        capturedAt: DateTime(2025, 12, 3, 12),
      ),
    ];

    test('returns an empty list when there are no photos', () {
      final result = PhotoTimelineGrouper.group([], now: now);

      expect(result, isEmpty);
    });

    test('groups photos into Today, Yesterday, and older dates', () {
      final result = PhotoTimelineGrouper.group(photos, now: now);

      expect(
        result.map((group) => group.title).toList(),
        ['Today', 'Yesterday', 'Dec 3', 'Dec 3, 2025'],
      );
    });

    test('sorts groups and photos newest first', () {
      final result = PhotoTimelineGrouper.group(photos, now: now);

      expect(result.first.photos.first.id, 'photo_001');
      expect(result.last.photos.first.id, 'photo_004');
    });

    test('groups photos captured on the same calendar day', () {
      final sameDayPhotos = [
        PhotoItem(
          id: 'photo_001',
          imageUrl: 'image_001',
          capturedAt: DateTime(2026, 12, 5, 8),
        ),
        PhotoItem(
          id: 'photo_002',
          imageUrl: 'image_002',
          capturedAt: DateTime(2026, 12, 5, 22),
        ),
      ];

      final result = PhotoTimelineGrouper.group(
        sameDayPhotos,
        now: now,
      );

      expect(result, hasLength(1));
      expect(result.first.title, 'Today');
      expect(result.first.photos, hasLength(2));
      expect(result.first.photos.first.id, 'photo_002');
    });

    test('does not modify the original photo list', () {
      final originalIds = photos.map((photo) => photo.id).toList();

      PhotoTimelineGrouper.group(photos, now: now);

      expect(
        photos.map((photo) => photo.id).toList(),
        originalIds,
      );
    });

    test('handles month and year boundaries', () {
      final boundaryPhotos = [
        PhotoItem(
          id: 'photo_001',
          imageUrl: 'image_001',
          capturedAt: DateTime(2026, 12, 31, 23),
        ),
        PhotoItem(
          id: 'photo_002',
          imageUrl: 'image_002',
          capturedAt: DateTime(2026, 11, 30, 12),
        ),
      ];

      final result = PhotoTimelineGrouper.group(
        boundaryPhotos,
        now: DateTime(2027, 1, 1, 10),
      );

      expect(
        result.map((group) => group.title).toList(),
        ['Yesterday', 'Nov 30, 2026'],
      );
    });
  });
}
