import 'package:flutter/material.dart';
import '../core/l10n/ak_localizations.dart';
import '../core/models/ak_models.dart';
import '../core/theme/ak_colors.dart';
import '../core/theme/ak_spacing.dart';
import 'ak_availability_chip.dart';
import 'ak_button.dart';
import 'ak_verification_badge.dart';

/// Public-safe worker card for customer discovery results (Phase 1 MVP).
/// Shows NO ratings, reviews, or Book Now button (strictly hidden in MVP).
/// Shows Call button ONLY when the worker has consented to calls.
class AkWorkerCard extends StatelessWidget {
  const AkWorkerCard({
    super.key,
    required this.worker,
    required this.onViewProfile,
    this.onCall,
  });

  final AkWorkerCardData worker;
  final VoidCallback onViewProfile;
  final VoidCallback? onCall;

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final kmText = worker.distanceKm.round().toString();
    final visitText = worker.visitingCharge == 0
        ? l10n.visitingChargeFree
        : l10n.visitingChargeAmount(worker.visitingCharge.toString());

    return Card(
      child: InkWell(
        onTap: onViewProfile,
        borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
        child: Padding(
          padding: AkSpacing.cardPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AkColors.primaryTint,
                    child: Text(
                      worker.photoInitials ??
                          (worker.name.isNotEmpty ? worker.name[0] : 'K'),
                      style: textTheme.titleLarge?.copyWith(
                        color: AkColors.primaryDark,
                      ),
                    ),
                  ),
                  const SizedBox(width: AkSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          worker.name,
                          style: textTheme.titleMedium,
                          softWrap: true,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          worker.primaryService,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AkColors.primaryDark,
                            fontWeight: FontWeight.w500,
                          ),
                          softWrap: true,
                        ),
                        const SizedBox(height: 2),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 2),
                              child: Icon(
                                Icons.location_on_outlined,
                                size: 16,
                                color: AkColors.textSecondary,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                '${l10n.distanceAboutKm(kmText)} · ${worker.villageLabel}',
                                style: textTheme.bodySmall,
                                softWrap: true,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AkSpacing.sm),
              Wrap(
                spacing: AkSpacing.xs,
                runSpacing: AkSpacing.xs,
                children: [
                  AkAvailabilityChip(availability: worker.availability),
                  AkVerificationBadge(level: worker.verificationLevel),
                ],
              ),
              const SizedBox(height: AkSpacing.sm),
              Wrap(
                spacing: AkSpacing.md,
                runSpacing: AkSpacing.xxs,
                children: [
                  Text(
                    visitText,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    l10n.experienceYears(worker.experienceYears),
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: AkSpacing.sm),
              Wrap(
                spacing: AkSpacing.xs,
                runSpacing: AkSpacing.xs,
                children: [
                  if (worker.callConsented && onCall != null)
                    AkButton(
                      label: l10n.callButton,
                      icon: Icons.call_rounded,
                      variant: AkButtonVariant.accent,
                      expand: false,
                      onPressed: onCall,
                    ),
                  AkButton(
                    label: l10n.viewProfile,
                    icon: Icons.person_outline_rounded,
                    variant: AkButtonVariant.secondary,
                    expand: false,
                    onPressed: onViewProfile,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
