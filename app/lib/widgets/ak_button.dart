import 'package:flutter/material.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';

enum AkButtonVariant { primary, secondary, accent, destructive }

/// Accessible button with >= 48dp touch target, flexible height for 200% text,
/// and mandatory text label (never icon-only).
class AkButton extends StatelessWidget {
  const AkButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AkButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final AkButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final enabled = onPressed != null && !isLoading;

    final Color bg;
    final Color fg;
    final BorderSide side;

    switch (variant) {
      case AkButtonVariant.primary:
        bg = enabled ? AkColors.primary : AkColors.disabledBg;
        fg = enabled ? AkColors.textOnDark : AkColors.disabledText;
        side = BorderSide.none;
      case AkButtonVariant.accent:
        // Rule: ALWAYS dark text on saffron accent (#E8871E).
        bg = enabled ? AkColors.accent : AkColors.disabledBg;
        fg = enabled ? AkColors.onAccent : AkColors.disabledText;
        side = BorderSide.none;
      case AkButtonVariant.secondary:
        bg = AkColors.surface;
        fg = enabled ? AkColors.primary : AkColors.disabledText;
        side = BorderSide(
          color: enabled ? AkColors.primary : AkColors.border,
          width: 1.5,
        );
      case AkButtonVariant.destructive:
        bg = enabled ? AkColors.error : AkColors.disabledBg;
        fg = enabled ? AkColors.textOnDark : AkColors.disabledText;
        side = BorderSide.none;
    }

    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(fg),
            ),
          ),
          const SizedBox(width: AkSpacing.xs),
        ] else if (icon != null) ...[
          Icon(icon, size: 22, color: fg),
          const SizedBox(width: AkSpacing.xs),
        ],
        Flexible(
          child: Text(
            label,
            textAlign: TextAlign.center,
            softWrap: true,
            style: textTheme.labelLarge?.copyWith(color: fg),
          ),
        ),
      ],
    );

    final button = Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
        side: side,
      ),
      child: InkWell(
        onTap: enabled ? onPressed : null,
        borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: AkSpacing.primaryButtonHeight,
            minWidth: AkSpacing.minTouchTarget,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AkSpacing.md,
              vertical: AkSpacing.sm,
            ),
            child: Center(widthFactor: expand ? null : 1, child: content),
          ),
        ),
      ),
    );

    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      child: expand ? SizedBox(width: double.infinity, child: button) : button,
    );
  }
}

/// Sticky bottom bar holding the screen's single primary action.
class AkStickyBottomAction extends StatelessWidget {
  const AkStickyBottomAction({
    super.key,
    required this.child,
    this.caption,
  });

  final Widget child;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: const BoxDecoration(
        color: AkColors.surface,
        border: Border(top: BorderSide(color: AkColors.border)),
      ),
      padding: EdgeInsets.fromLTRB(
        AkSpacing.md,
        AkSpacing.sm,
        AkSpacing.md,
        AkSpacing.sm + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (caption != null) ...[
            Text(
              caption!,
              textAlign: TextAlign.center,
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: AkSpacing.xs),
          ],
          child,
        ],
      ),
    );
  }
}
