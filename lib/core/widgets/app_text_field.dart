import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_typography.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixIconPressed,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.enabled = true,
    this.errorText,
    this.onSubmitted,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixIconPressed;
  final bool obscureText;
  final TextInputType keyboardType;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final String? errorText;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      onChanged: onChanged,
      enabled: enabled,
      onSubmitted: onSubmitted,
      style: AppTypography.body,
      decoration: InputDecoration(
        label: label == null ? null : Text(label!),
        hint: hint == null ? null : Text(hint!),
        prefixIcon: prefixIcon == null
            ? null
            : Icon(prefixIcon, size: AppSizes.iconMedium),
        suffixIcon: _buildSuffixIcon(),
        errorText: errorText,
      ),
    );
  }

  Widget? _buildSuffixIcon() {
    if (suffixIcon == null) return null;

    final icon = Icon(suffixIcon, size: AppSizes.iconMedium);

    if (onSuffixIconPressed == null) return icon;

    return IconButton(
      icon: icon,
      onPressed: onSuffixIconPressed,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      tooltip: null,
    );
  }
}
