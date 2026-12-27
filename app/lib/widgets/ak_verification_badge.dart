import 'package:flutter/material.dart';
import '../core/l10n/ak_localizations.dart';
import '../core/models/ak_models.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';

/// Verification badge (SRS 12.4, OD-05).
/// Always clarifies that a badge confirms identity checks only, not work quality.
class AkVerificationBadge extends StatelessWidget {
  const AkVerificationBadge({
    super.key,
    required this.level,
    this.showDisclaimer = false,
  });

  final AkVerificationLevel level;
  final bool showDisclaimer;

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    final Color bg;
    final Color fg;
    final IconData icon;
    final String label;

    switch (level) {
      case AkVerificationLevel.idChecked:
        bg = AkColors.primaryTint;
        fg = AkColors.primaryDark;
        icon = Icons.verified_user_rounded;
        label = l10n.badgeIdChecked;
      case AkVerificationLevel.phoneVerified:
        bg = AkColors.successTint;
        fg = AkColors.success;
        icon = Icons.verified_rounded;
        label = l10n.badgePhoneVerified;
      case AkVerificationLevel.none:
        bg = AkColors.surfaceMuted;
        fg = AkColors.textSecondary;
        icon = Icons.shield_outlined;
        label = l10n.badgeNone;
    }

    final badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AkSpacing.radiusPill),
        border: Border.all(color: fg.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: fg),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              softWrap: true,
              style: textTheme.labelSmall?.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );

    if (!showDisclaimer) return badge;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        badge,
        const SizedBox(height: AkSpacing.xxs),
        Text(
          l10n.badgeDisclaimer,
          style: textTheme.bodySmall,
        ),
      ],
    );
  }
}
