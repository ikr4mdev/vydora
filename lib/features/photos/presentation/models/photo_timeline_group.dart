import 'package:vydora/features/photos/domain/entities/photo_item.dart';

class PhotoTimelineGroup {
  const PhotoTimelineGroup({
    required this.title,
    required this.photos,
  });

  final String title;
  final List<PhotoItem> photos;
}
