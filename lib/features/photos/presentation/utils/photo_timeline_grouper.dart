import 'package:vydora/features/photos/domain/entities/photo_item.dart';
import 'package:vydora/features/photos/presentation/models/photo_timeline_group.dart';

abstract final class PhotoTimelineGrouper {
  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static List<PhotoTimelineGroup> group(
    List<PhotoItem> photos, {
    DateTime? now,
  }) {
    if (photos.isEmpty) {
      return const [];
    }

    final currentDate = now ?? DateTime.now();
    final today = DateTime(
      currentDate.year,
      currentDate.month,
      currentDate.day,
    );
    final yesterday = today.subtract(const Duration(days: 1));

    final sortedPhotos = List<PhotoItem>.of(photos)
      ..sort(
        (a, b) => b.capturedAt.compareTo(a.capturedAt),
      );

    final groupedPhotos = <DateTime, List<PhotoItem>>{};

    for (final photo in sortedPhotos) {
      final date = photo.capturedAt;
      final dateKey = DateTime(date.year, date.month, date.day);

      groupedPhotos.putIfAbsent(dateKey, () => []).add(photo);
    }

    return List.unmodifiable(
      groupedPhotos.entries.map((entry) {
        final date = entry.key;

        return PhotoTimelineGroup(
          title: _formatDate(
            date,
            today: today,
            yesterday: yesterday,
          ),
          photos: List.unmodifiable(entry.value),
        );
      }),
    );
  }

  static String _formatDate(
    DateTime date, {
    required DateTime today,
    required DateTime yesterday,
  }) {
    if (date == today) {
      return 'Today';
    }

    if (date == yesterday) {
      return 'Yesterday';
    }

    final month = _months[date.month - 1];
    final year = date.year == today.year ? '' : ', ${date.year}';

    return '$month ${date.day}$year';
  }
}
