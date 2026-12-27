import 'package:flutter/material.dart';
import '../core/l10n/ak_localizations.dart';
import '../core/models/ak_models.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';

/// Profile lifecycle status badge covering all 7 SRS 12.4 worker states.
class AkStatusBadge extends StatelessWidget {
  const AkStatusBadge({
    super.key,
    required this.status,
  });

  final AkProfileStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    final (Color bg, Color fg, IconData icon, String label) = switch (status) {
      AkProfileStatus.draft => (
          AkColors.surfaceMuted,
          AkColors.textSecondary,
          Icons.edit_note_rounded,
          l10n.statusDraft,
        ),
      AkProfileStatus.pending => (
          AkColors.warningTint,
          AkColors.warning,
          Icons.hourglass_top_rounded,
          l10n.statusPending,
        ),
      AkProfileStatus.changesRequested => (
          AkColors.accentTint,
          AkColors.onAccent,
          Icons.feedback_outlined,
          l10n.statusChangesRequested,
        ),
      AkProfileStatus.approved => (
          AkColors.successTint,
          AkColors.success,
          Icons.check_circle_rounded,
          l10n.statusApproved,
        ),
      AkProfileStatus.rejected => (
          AkColors.errorTint,
          AkColors.error,
          Icons.cancel_rounded,
          l10n.statusRejected,
        ),
      AkProfileStatus.paused => (
          AkColors.primaryTint,
          AkColors.primaryDark,
          Icons.pause_circle_rounded,
          l10n.statusPaused,
        ),
      AkProfileStatus.suspended => (
          AkColors.errorTint,
          AkColors.error,
          Icons.block_rounded,
          l10n.statusSuspended,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AkSpacing.radiusPill),
        border: Border.all(color: fg.withValues(alpha: 0.35)),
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
  }
}
