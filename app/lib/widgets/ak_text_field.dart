import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';

/// Labelled, voice-typing-friendly text field with high-contrast error display.
class AkTextField extends StatelessWidget {
  const AkTextField({
    super.key,
    required this.label,
    this.controller,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.prefixText,
    this.keyboardType,
    this.inputFormatters,
    this.maxLength,
    this.maxLines = 1,
    this.onChanged,
    this.enabled = true,
  });

  final String label;
  final TextEditingController? controller;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final IconData? prefixIcon;
  final String? prefixText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final int maxLines;
  final ValueChanged<String>? onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.titleSmall?.copyWith(color: AkColors.textPrimary),
        ),
        const SizedBox(height: AkSpacing.xs),
        TextField(
          controller: controller,
          enabled: enabled,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          maxLength: maxLength,
          maxLines: maxLines,
          onChanged: onChanged,
          style: textTheme.bodyLarge,
          decoration: InputDecoration(
            hintText: hintText,
            helperText: errorText == null ? helperText : null,
            helperMaxLines: 3,
            errorText: errorText,
            errorMaxLines: 3,
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, color: AkColors.textSecondary, size: 22)
                : null,
            prefixText: prefixText,
            prefixStyle: textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: AkColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
