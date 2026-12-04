import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/onboarding/presentation/constants/welcome_constants.dart';

class WelcomeHero extends StatefulWidget {
  const WelcomeHero({super.key});

  static const double _maxHeight = 300;
  static const double _aspectRatio = 4 / 3;

  @override
  State<WelcomeHero> createState() => _WelcomeHeroState();
}

class _WelcomeHeroState extends State<WelcomeHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _pulseAnimation =
        Tween<double>(
          begin: 1.0,
          end: 1.04,
        ).animate(
          CurvedAnimation(
            parent: _pulseController,
            curve: Curves.easeInOut,
          ),
        );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (MediaQuery.disableAnimationsOf(context)) {
      _pulseController.stop();
      _pulseController.value = 0;
    } else {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double height = (width / WelcomeHero._aspectRatio).clamp(
          0.0,
          WelcomeHero._maxHeight,
        );

        return SizedBox(
          width: width,
          height: height,
          child: ClipRRect(
            borderRadius: AppRadius.xl,
            child: Stack(
              children: [
                Positioned.fill(
                  child: const ColoredBox(
                    color: AppColorScheme.surfaceContainerLowest,
                  ),
                ),

                Center(
                  child: Container(
                    width: 224,
                    height: 224,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Color(0x339A5BFE),
                          Colors.transparent,
                        ],
                        stops: [0.0, 1.0],
                      ),
                    ),
                  ),
                ),

                // rings
                Center(
                  child: AnimatedBuilder(
                    animation: _pulseAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _pulseAnimation.value,
                        child: child,
                      );
                    },
                    child: Container(
                      width: 144,
                      height: 144,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xff9A5BFE).withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),

                Center(
                  child: Container(
                    width: 128,
                    height: 128,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFC8C5CD).withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColorScheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFF9A5BFE),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          WelcomeConstants.heroPrivateLabel,
                          style: AppTypography.label.copyWith(
                            color: AppColorScheme.tertiary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  left: 16,
                  bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColorScheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.lock_outline,
                          size: AppSizes.iconXSmall,
                          color: AppColorScheme.tertiary,
                        ),

                        const SizedBox(width: 6),
                        Text(
                          WelcomeConstants.heroVaultLabel,
                          style: AppTypography.label.copyWith(
                            color: AppColorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // logo
                Center(
                  child: SizedBox(
                    width: 112,
                    height: 121,
                    child: SvgPicture.asset(
                      WelcomeConstants.heroShieldAsset,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
