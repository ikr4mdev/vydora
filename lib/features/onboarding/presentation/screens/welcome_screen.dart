import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/features/onboarding/presentation/constants/welcome_constants.dart';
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
                    const SizedBox(height: AppSpacing.sm),
                    const WelcomeHero(),
                    const SizedBox(height: AppSpacing.md),
                    const WelcomeIntro(),
                    const SizedBox(height: AppSpacing.lg),
                    const WelcomeFeatureCard(
                      icon: Icons.folder,
                      title: WelcomeConstants.firstFeatureTitle,
                      label: WelcomeConstants.firstFeatureLabel,
                      description: WelcomeConstants.firstFeatureDescription,
                    ),

                    const SizedBox(height: AppSpacing.md),

                    const WelcomeFeatureCard(
                      icon: Icons.collections_bookmark,
                      title: WelcomeConstants.secondFeatureTitle,
                      label: WelcomeConstants.secondFeatureLabel,
                      description: WelcomeConstants.secondFeatureDescription,
                    ),

                    const SizedBox(height: AppSpacing.md),

                    const WelcomeFeatureCard(
                      icon: Icons.download,
                      title: WelcomeConstants.thirdFeatureTitle,
                      label: WelcomeConstants.thirdFeatureLabel,
                      description: WelcomeConstants.thirdFeatureDescription,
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
            vertical: AppSpacing.lg,
          ),
          child: WelcomeActions(
            onGetStarted: () {},
          ),
        ),
      ),
    );
  }
}
