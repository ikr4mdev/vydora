import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/features/onboarding/presentation/widgets/welcome_actions.dart';
import 'package:vydora/features/onboarding/presentation/widgets/welcome_feature_card.dart';
import 'package:vydora/features/onboarding/presentation/widgets/welcome_header.dart';
import 'package:vydora/features/onboarding/presentation/widgets/welcome_hero.dart';
import 'package:vydora/features/onboarding/presentation/widgets/welcome_intro.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: AppSpacing.screenHorizontalPadding,
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Column(
                  children: [
                    WelcomeHeader(onSkip: () {}),
                    const SizedBox(height: AppSpacing.lg),
                    const WelcomeHero(),
                    const SizedBox(height: AppSpacing.md),
                    const WelcomeIntro(),
                    const SizedBox(height: AppSpacing.lg),
                    const WelcomeFeatureCard(
                      icon: Icons.folder_open_outlined,
                      title: 'Organized Vault',
                      label: 'ONE PLACE',
                      description: 'Keep your photos, videos, and documents together in one personal vault.',
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    const WelcomeFeatureCard(
                      icon: Icons.collections_bookmark_outlined,
                      title: 'Easy Access',
                      label: 'EASY BROWSING',
                      description: 'Browse your content in one place and find what you need with ease.',
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: WelcomeActions(
            onGetStarted: () {},
            onRestoreBackup: () {},
          ),
        ),
      ),
    );
  }
}
