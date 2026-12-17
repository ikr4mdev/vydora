import 'package:material_ui/material_ui.dart';
import 'package:vydora/core/widgets/app_empty_state.dart';

class EmptyContainer extends StatelessWidget {
  const EmptyContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      icon: Icons.videocam_outlined,
      title: "No videos yet",
      description: "Your imported videos will appear here.",
      actionLabel: "Import Video",
      onActionPressed: () {},
    );
  }
}
