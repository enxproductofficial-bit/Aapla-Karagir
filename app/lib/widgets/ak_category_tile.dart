import 'package:flutter/material.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';

/// Category tile guaranteed to be at least 96dp x 96dp with icon + text label.
class AkCategoryTile extends StatelessWidget {
  const AkCategoryTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.isSelected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bg = isSelected ? AkColors.primaryTint : AkColors.surface;
    final borderColor = isSelected ? AkColors.primary : AkColors.border;
    final iconBg = isSelected ? AkColors.primary : AkColors.accentTint;
    final iconColor = isSelected ? AkColors.textOnDark : AkColors.onAccent;

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          side: BorderSide(color: borderColor, width: isSelected ? 2 : 1),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: AkSpacing.minCategoryTile,
              minHeight: AkSpacing.minCategoryTile,
            ),
            child: Padding(
              padding: const EdgeInsets.all(AkSpacing.sm),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius: BorderRadius.circular(AkSpacing.radiusSm),
                    ),
                    child: Icon(icon, size: 26, color: iconColor),
                  ),
                  const SizedBox(height: AkSpacing.xs),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    softWrap: true,
                    style: textTheme.labelMedium?.copyWith(
                      color: isSelected
                          ? AkColors.primaryDark
                          : AkColors.textPrimary,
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
