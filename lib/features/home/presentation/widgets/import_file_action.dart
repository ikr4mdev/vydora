import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/core/widgets/app_button.dart';

class ImportFileAction extends StatelessWidget {
  const ImportFileAction({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: "Import & Encrypt New File",
      trailingIcon: Icons.add_circle_outline,
      onPressed: onPressed,
      iconSize: AppSizes.iconMedium,
    );
  }
}
