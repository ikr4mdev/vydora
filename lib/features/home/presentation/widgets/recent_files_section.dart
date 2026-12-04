import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/home/presentation/widgets/recent_file_card.dart';

class RecentFilesSection extends StatefulWidget {
  const RecentFilesSection({super.key});

  static const double _cardHeight = 190;
  static const double _viewportFraction = 0.78;

  @override
  State<RecentFilesSection> createState() => _RecentFilesSectionState();
}

class _RecentFilesSectionState extends State<RecentFilesSection> {
  late final PageController _pageController;

  final recentFiles = [
    (
      fileName: 'vacation_photo.jpg',
      fileType: 'Photo',
      date: 'Today · 10:42 AM',
      fileSize: '4.8 MB',
      icon: Icons.image_outlined,
      mediaUrl: 'https://images.unsplash.com/photo-1526715058896-23f69a067d99?q=80&w=1548&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
    ),
    (
      fileName: 'family_video.mp4',
      fileType: 'Video',
      date: 'Yesterday',
      fileSize: '128 MB',
      icon: Icons.video_file_outlined,
      mediaUrl: 'https://images.unsplash.com/photo-1526715058896-23f69a067d99?q=80&w=1548&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
    ),
    (
      fileName: 'personal_notes.pdf',
      fileType: 'Document',
      date: 'Nov 30',
      fileSize: '2.1 MB',
      icon: Icons.description_outlined,
      mediaUrl: null,
    ),
  ];

  @override
  void initState() {
    super.initState();

    _pageController = PageController(
      viewportFraction: RecentFilesSection._viewportFraction,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                'RECENT FILES',
                style: AppTypography.headingMedium,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'View All',
                style: AppTypography.label,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: RecentFilesSection._cardHeight,
          child: PageView.builder(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            itemCount: recentFiles.length,
            padEnds: false,
            reverse: Directionality.of(context) == TextDirection.ltr,
            itemBuilder: (context, index) {
              final file = recentFiles[index];

              return Padding(
                padding: const EdgeInsetsDirectional.only(
                  end: AppSpacing.md,
                ),
                child: RecentFileCard(
                  fileName: file.fileName,
                  fileType: file.fileType,
                  date: file.date,
                  fileSize: file.fileSize,
                  icon: file.icon,
                  mediaUrl: file.mediaUrl,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
