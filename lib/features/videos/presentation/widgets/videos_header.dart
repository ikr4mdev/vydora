import 'package:material_ui/material_ui.dart';
import 'package:vydora/core/widgets/app_media_header.dart';

class VideosHeader extends StatelessWidget {
  const VideosHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AppMediaHeader(
      title: "Videos",
      isSelectionMode: false,
      canSelect: false,
      onBackPressed: () {},
      onSelectPressed: () {},
      onImportPressed: () {},
    );
  }
}
