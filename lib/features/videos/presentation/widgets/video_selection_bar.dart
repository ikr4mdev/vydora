import 'package:material_ui/material_ui.dart';
import 'package:vydora/core/widgets/app_media_selection_bar.dart';

class VideoSelectionBar extends StatelessWidget {
  const VideoSelectionBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppMediaSelectionBar(
      onExportPressed: () {},
      onAddToAlbumPressed: () {},
      onDeletePressed: () {},
    );
  }
}
