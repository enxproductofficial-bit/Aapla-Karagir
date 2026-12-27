import 'package:flutter/material.dart';
import '../core/l10n/ak_localizations.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';
import 'ak_button.dart';

/// Just-in-time permission primer sheet/card explaining plainly WHY location
/// or camera permission is requested before triggering the OS dialog (SRS 13.1).
class AkPermissionPrimerCard extends StatelessWidget {
  const AkPermissionPrimerCard({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    required this.allowLabel,
    required this.onAllow,
    required this.onDismiss,
  });

  final IconData icon;
  final String title;
  final String body;
  final String allowLabel;
  final VoidCallback onAllow;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: AkSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AkColors.primaryTint,
                    borderRadius: BorderRadius.circular(AkSpacing.radiusSm),
                  ),
                  child: Icon(icon, color: AkColors.primary, size: 24),
                ),
                const SizedBox(width: AkSpacing.sm),
                Expanded(
                  child: Text(title, style: textTheme.titleMedium),
                ),
              ],
            ),
            const SizedBox(height: AkSpacing.xs),
            Text(body, style: textTheme.bodyMedium),
            const SizedBox(height: AkSpacing.md),
            Wrap(
              spacing: AkSpacing.xs,
              runSpacing: AkSpacing.xs,
              children: [
                AkButton(
                  label: allowLabel,
                  icon: Icons.check_rounded,
                  variant: AkButtonVariant.primary,
                  expand: false,
                  onPressed: onAllow,
                ),
                AkButton(
                  label: l10n.notNow,
                  variant: AkButtonVariant.secondary,
                  expand: false,
                  onPressed: onDismiss,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
