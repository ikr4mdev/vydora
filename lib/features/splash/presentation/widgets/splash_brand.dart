import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/core/widgets/app_logo.dart';
import 'package:vydora/features/splash/presentation/widgets/splash_brand_text.dart';
import 'package:vydora/features/splash/presentation/widgets/splash_status.dart';

class SplashBrand extends StatelessWidget {
  const SplashBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _LogoEmblem(),
        SizedBox(
          height: AppSpacing.xl,
        ),
        SplashBrandText(),
        SizedBox(
          height: AppSpacing.xxl,
        ),
        SplashStatus(),
      ],
    );
  }
}

class _LogoEmblem extends StatelessWidget {
  const _LogoEmblem();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer translucent ring
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              color: AppColorScheme.surfaceContainerHigh.withValues(
                alpha: 0.4,
              ),
              shape: BoxShape.circle,
            ),
          ),

          // Inner circular surface
          Container(
            width: 128,
            height: 128,
            decoration: BoxDecoration(
              color: AppColorScheme.surfaceContainer,
              shape: BoxShape.circle,
            ),
          ),

          // Centered logo
          const AppLogo(logoSize: 96),

          // Sensor dots
          const Padding(
            padding: EdgeInsets.all(8),
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: _SensorDot(),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: _SensorDot(),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: _SensorDot(),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: _SensorDot(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SensorDot extends StatelessWidget {
  const _SensorDot();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColorScheme.tertiary.withValues(alpha: 0.6),
        shape: BoxShape.circle,
      ),
      child: SizedBox(
        width: 4,
        height: 4,
      ),
    );
  }
}
