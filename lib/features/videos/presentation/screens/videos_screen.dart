import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/core/widgets/app_divider.dart';
import 'package:vydora/features/videos/presentation/utils/video_sorter.dart';
import 'package:vydora/features/videos/presentation/widgets/video_list.dart';
import 'package:vydora/features/videos/presentation/widgets/video_sort_menu.dart';
import 'package:vydora/features/videos/presentation/widgets/videos_header.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const VideosHeader(),
            VideoSortMenu(
              onChanged: (value) {},
              selectedOption: VideoSortOption.dateAddedNewest,
            ),
            const AppDivider(
              thickness: 1,
              color: AppColorScheme.outlineVariant,
            ),
            const Expanded(child: VideoList()),
          ],
        ),
      ),
    );
  }
}
