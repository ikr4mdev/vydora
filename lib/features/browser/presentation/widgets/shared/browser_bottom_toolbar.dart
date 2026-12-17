import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_colors.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/core/widgets/app_icon_button.dart';
import 'package:vydora/features/browser/presentation/bloc/browser/browser_cubit.dart';
import 'package:vydora/features/browser/presentation/bloc/browser/browser_state.dart';
import 'package:vydora/features/browser/presentation/managers/browser_web_view_manager.dart';

class BrowserBottomToolbar extends StatelessWidget {
  const BrowserBottomToolbar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BrowserCubit, BrowserState>(
      builder: (context, state) {
        final manager = context.read<BrowserWebViewManager>();

        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            border: Border(
              top: BorderSide(width: 1, color: AppColors.outlineVariant),
            ),
          ),
          child: SafeArea(
            child: Container(
              constraints: const BoxConstraints(
                maxWidth: 640,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  AppIconButton(
                    foregroundColor: !state.canGoBack
                        ? AppColorScheme.outline
                        : AppColorScheme.onSurface,
                    icon: PhosphorIconsRegular.arrowLeft,
                    onPressed: (state.canGoBack && state.activeTabId != null)
                        ? () {
                            manager.getController(state.activeTabId!)?.goBack();
                          }
                        : null,
                  ),
                  AppIconButton(
                    foregroundColor: !state.canGoForward
                        ? AppColorScheme.outline
                        : AppColorScheme.onSurface,
                    icon: PhosphorIconsRegular.arrowRight,
                    onPressed: (state.canGoForward && state.activeTabId != null)
                        ? () {
                            manager
                                .getController(state.activeTabId!)
                                ?.goForward();
                          }
                        : null,
                  ),
                  AppIconButton(
                    foregroundColor: AppColorScheme.onSurface,
                    icon: PhosphorIconsRegular.bookmarkSimple,
                    onPressed: () {},
                  ),
                  AppIconButton(
                    foregroundColor: AppColorScheme.onSurface,
                    icon: PhosphorIconsRegular.cards,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
