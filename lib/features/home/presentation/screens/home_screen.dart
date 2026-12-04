import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/features/home/presentation/widgets/category_section.dart';
import 'package:vydora/features/home/presentation/widgets/home_header.dart';
import 'package:vydora/features/home/presentation/widgets/import_file_action.dart';
import 'package:vydora/features/home/presentation/widgets/recent_files_section.dart';
import 'package:vydora/features/home/presentation/widgets/secure_storage_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const double _maxContentWidth = 680;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: AppSpacing.screenHorizontalPadding,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: _maxContentWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeHeader(
                    onSettingsPressed: () {},
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SecureStorageCard(
                    usedBytes: 42,
                    totalDeviceBytes: 128,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  ImportFileAction(onPressed: () {}),
                  const SizedBox(height: AppSpacing.xl),
                  const CategorySection(),
                  const SizedBox(height: AppSpacing.xl),
                  const RecentFilesSection(),
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
