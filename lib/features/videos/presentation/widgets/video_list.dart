import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/core/widgets/app_divider.dart';
import 'package:vydora/features/videos/presentation/screens/video_player_screen.dart';
import 'package:vydora/features/videos/presentation/widgets/video_list_item.dart';
import 'package:vydora/features/videos/data/mock/videos_mock_data.dart';

class VideoList extends StatelessWidget {
  const VideoList({super.key});

  @override
  Widget build(BuildContext context) {
    final videos = VideosMockData.videos;
    return ListView.separated(
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];

        return VideoListItem(
          video: video,
          isSelectionMode: false,
          isSelected: false,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => VideoPlayerScreen(
                  video: video,
                ),
              ),
            );
          },
          onActionSelected: (value) {},
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return const AppDivider(
          thickness: 0.5,
          color: AppColorScheme.outlineVariant,
        );
      },
    );
  }
}
