import 'package:flutter/material.dart';
import '../core/l10n/ak_localizations.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';

/// Tappable location chip showing selected village/PIN with an explicit Change label.
class AkLocationChip extends StatelessWidget {
  const AkLocationChip({
    super.key,
    required this.locationLabel,
    required this.onTap,
  });

  final String locationLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: '$locationLabel, ${l10n.changeLocation}',
      child: Material(
        color: AkColors.primaryTint,
        borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AkSpacing.minTouchTarget),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AkSpacing.sm,
                vertical: AkSpacing.xs,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: AkColors.primary,
                    size: 22,
                  ),
                  const SizedBox(width: AkSpacing.xs),
                  Expanded(
                    child: Text(
                      locationLabel,
                      softWrap: true,
                      style: textTheme.titleSmall?.copyWith(
                        color: AkColors.primaryDark,
                      ),
                    ),
                  ),
                  const SizedBox(width: AkSpacing.xs),
                  Text(
                    l10n.changeLocation,
                    style: textTheme.labelMedium?.copyWith(
                      color: AkColors.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
