import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';

/// 6-digit accessible OTP input boxes with auto-advance, backspace handling,
/// error highlight, and support for 320dp widths without overflow.
class AkOtpInput extends StatefulWidget {
  const AkOtpInput({
    super.key,
    required this.label,
    this.length = 6,
    this.errorText,
    this.helperText,
    this.onChanged,
    this.onCompleted,
  });

  final String label;
  final int length;
  final String? errorText;
  final String? helperText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  @override
  State<AkOtpInput> createState() => _AkOtpInputState();
}

class _AkOtpInputState extends State<AkOtpInput> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final n in _focusNodes) {
      n.dispose();
    }
    super.dispose();
  }

  String get _code => _controllers.map((c) => c.text).join();

  void _handleChanged(int index, String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length > 1) {
      // Handle pasted OTP across boxes.
      for (var i = 0; i < widget.length; i++) {
        _controllers[i].text = i < digits.length ? digits[i] : '';
      }
      final nextIndex = digits.length.clamp(0, widget.length - 1);
      _focusNodes[nextIndex].requestFocus();
    } else if (digits.isNotEmpty) {
      _controllers[index].text = digits;
      _controllers[index].selection = const TextSelection.collapsed(offset: 1);
      if (index < widget.length - 1) {
        _focusNodes[index + 1].requestFocus();
      }
    } else if (index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    final current = _code;
    widget.onChanged?.call(current);
    if (current.length == widget.length) {
      widget.onCompleted?.call(current);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: textTheme.titleSmall),
        const SizedBox(height: AkSpacing.xs),
        Row(
          children: List.generate(widget.length, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: index == widget.length - 1 ? 0 : AkSpacing.xxs + 2,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AkSpacing.minTouchTarget,
                  ),
                  child: TextField(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    style: textTheme.titleLarge,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      counterText: '',
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 2,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(AkSpacing.radiusSm),
                        borderSide: BorderSide(
                          color: hasError
                              ? AkColors.error
                              : AkColors.borderStrong,
                          width: hasError ? 1.5 : 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(AkSpacing.radiusSm),
                        borderSide: BorderSide(
                          color: hasError ? AkColors.error : AkColors.primary,
                          width: 2,
                        ),
                      ),
                    ),
                    onChanged: (value) => _handleChanged(index, value),
                  ),
                ),
              ),
            );
          }),
        ),
        if (hasError) ...[
          const SizedBox(height: AkSpacing.xs),
          Text(
            widget.errorText!,
            style: textTheme.bodySmall?.copyWith(
              color: AkColors.error,
              fontWeight: FontWeight.w500,
            ),
          ),
        ] else if (widget.helperText != null) ...[
          const SizedBox(height: AkSpacing.xs),
          Text(widget.helperText!, style: textTheme.bodySmall),
        ],
      ],
    );
  }
}
