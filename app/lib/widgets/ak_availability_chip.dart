import 'package:flutter/material.dart';
import '../core/l10n/ak_localizations.dart';
import '../core/models/ak_models.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';

/// Availability pill chip for Phase 1 MVP: ONLY Available / Not available.
class AkAvailabilityChip extends StatelessWidget {
  const AkAvailabilityChip({
    super.key,
    required this.availability,
  });

  final AkAvailability availability;

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isAvailable = availability == AkAvailability.available;

    final bg = isAvailable ? AkColors.successTint : AkColors.surfaceMuted;
    final fg = isAvailable ? AkColors.success : AkColors.textSecondary;
    final icon = isAvailable ? Icons.check_circle_rounded : Icons.pause_circle_rounded;
    final label = isAvailable ? l10n.available : l10n.notAvailable;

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
