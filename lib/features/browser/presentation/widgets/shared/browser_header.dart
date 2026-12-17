import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/core/widgets/app_divider.dart';
import 'package:vydora/core/widgets/app_icon_button.dart';
import 'package:vydora/core/widgets/app_text_field.dart';
import 'package:vydora/features/browser/presentation/utils/constants/browser_home_constants.dart';

class BrowserHeader extends StatefulWidget {
  const BrowserHeader({super.key, this.onAddressSubmitted});

  final ValueChanged<String>? onAddressSubmitted;

  @override
  State<BrowserHeader> createState() => _BrowserHeaderState();
}

class _BrowserHeaderState extends State<BrowserHeader> {
  final TextEditingController _textEditingController = TextEditingController();

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppIconButton(
                icon: PhosphorIconsRegular.squaresFour,
                foregroundColor: AppColorScheme.actionAccent,
                onPressed: () {},
              ),
              const SizedBox(
                width: AppSpacing.sm,
              ),
              Expanded(
                child: SizedBox(
                  height: AppSizes.sButtonHeight,
                  child: AppTextField(
                    hint: BrowserHomeConstants.searchHint,
                    keyboardType: TextInputType.text,
                    suffixIcon: Icons.search,
                    controller: _textEditingController,
                    onSubmitted: widget.onAddressSubmitted,
                  ),
                ),
              ),
              const SizedBox(
                width: AppSpacing.sm,
              ),
              AppIconButton(
                icon: PhosphorIconsRegular.dotsThreeVertical,
                foregroundColor: AppColorScheme.onSurface,
                onPressed: () {},
              ),
            ],
          ),
          AppDivider(),
        ],
      ),
    );
  }
}
