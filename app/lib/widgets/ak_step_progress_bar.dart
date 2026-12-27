import 'package:flutter/material.dart';
import '../core/l10n/ak_localizations.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';

/// Multi-step progress bar for the 7-step worker registration wizard.
class AkStepProgressBar extends StatelessWidget {
  const AkStepProgressBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.isDraftSaved = true,
  });

  final int currentStep;
  final int totalSteps;
  final bool isDraftSaved;

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final safeStep = currentStep.clamp(1, totalSteps);
    final progress = safeStep / totalSteps;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AkSpacing.xs,
            runSpacing: AkSpacing.xxs,
            children: [
            Text(
              l10n.stepProgressLabel(safeStep, totalSteps),
              style: textTheme.titleSmall?.copyWith(color: AkColors.primaryDark),
            ),
            if (isDraftSaved)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.cloud_done_outlined,
                    size: 16,
                    color: AkColors.success,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    l10n.draftSaved,
                    style: textTheme.labelSmall?.copyWith(
                      color: AkColors.success,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
          ],
          ),
        ),
        const SizedBox(height: AkSpacing.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(AkSpacing.radiusPill),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: AkColors.surfaceMuted,
            valueColor: const AlwaysStoppedAnimation<Color>(AkColors.primary),
          ),
        ),
        const SizedBox(height: AkSpacing.xs),
        Row(
          children: List.generate(totalSteps, (index) {
            final done = index < safeStep;
            return Expanded(
              child: Container(
                height: 4,
                margin: EdgeInsets.only(right: index == totalSteps - 1 ? 0 : 4),
                decoration: BoxDecoration(
                  color: done ? AkColors.accent : AkColors.border,
                  borderRadius: BorderRadius.circular(AkSpacing.radiusPill),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
