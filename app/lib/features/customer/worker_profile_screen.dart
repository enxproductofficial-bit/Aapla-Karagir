import 'package:flutter/material.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/l10n/ak_localizations.dart';
import '../../core/models/ak_models.dart';
import '../../core/state/ak_app_state.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';

/// Screen 8: Public Worker Profile (FR-036, FR-037, FR-038, FR-039, SRS 13.3).
/// STRICTLY omits: full address, DOB, gender, exact coordinates, ratings,
/// reviews, and Book Now button.
/// Shows Call and WhatsApp ONLY when the worker gave separate explicit consent.
class WorkerProfileScreen extends StatelessWidget {
  const WorkerProfileScreen({
    super.key,
    required this.state,
    required this.worker,
    required this.onCall,
    required this.onWhatsApp,
    required this.onToggleFavourite,
    required this.onShare,
    required this.onReport,
  });

  final AkAppState state;
  final AkWorkerProfile worker;
  final VoidCallback onCall;
  final VoidCallback onWhatsApp;
  final VoidCallback onToggleFavourite;
  final VoidCallback onShare;
  final VoidCallback onReport;

  String _chargeText(AkCustomerStrings s, AkWorkerServiceCharge svc) {
    return switch (svc.chargeType) {
      AkChargeType.fixed => s.chargeFixed(svc.amount ?? 0),
      AkChargeType.startingFrom => s.chargeStartingFrom(svc.amount ?? 0),
      AkChargeType.onInspection => s.chargeOnInspection,
    };
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final l10n = AkLocalizations.of(context);
    final s = AkCustomerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isFav = state.isFavourite(worker.id);
    final visitText = worker.visitingCharge == 0
        ? l10n.visitingChargeFree
        : l10n.visitingChargeAmount(worker.visitingCharge.toString());

    return Scaffold(
      appBar: AppBar(
        title: Text(s.workerProfileTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AkSpacing.md,
          AkSpacing.md,
          AkSpacing.md,
          AkSpacing.xl,
        ),
        children: [
          // Header card
          Card(
            child: Padding(
              padding: AkSpacing.cardPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 34,
                        backgroundColor: AkColors.primaryTint,
                        child: Text(
                          worker.initials,
                          style: textTheme.headlineSmall?.copyWith(
                            color: AkColors.primaryDark,
                          ),
                        ),
                      ),
                      const SizedBox(width: AkSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              worker.name.of(locale),
                              style: textTheme.headlineSmall,
                            ),
                            Text(
                              worker.primaryService.of(locale),
                              style: textTheme.titleSmall?.copyWith(
                                color: AkColors.primary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${s.workerIdLabel}: ${worker.workerCode}',
                              style: textTheme.bodySmall,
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
                      AkVerificationBadge(
                        level: worker.verificationLevel,
                        showDisclaimer: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: AkSpacing.sm),
                  const Divider(),
                  const SizedBox(height: AkSpacing.sm),
                  Wrap(
                    spacing: AkSpacing.md,
                    runSpacing: AkSpacing.xs,
                    children: [
                      Text(
                        '${l10n.distanceAboutKm(worker.distanceKm.round().toString())} · ${worker.villageLabel.of(locale)}',
                        style: textTheme.bodyMedium,
                      ),
                      Text(
                        l10n.experienceYears(worker.experienceYears),
                        style: textTheme.bodyMedium,
                      ),
                      Text(
                        visitText,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AkSpacing.sm),
                  // Secondary actions with explicit text labels
                  Wrap(
                    spacing: AkSpacing.xs,
                    runSpacing: AkSpacing.xs,
                    children: [
                      AkButton(
                        label: isFav ? s.favouriteRemove : s.favouriteAdd,
                        icon: isFav
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        variant: AkButtonVariant.secondary,
                        expand: false,
                        onPressed: onToggleFavourite,
                      ),
                      AkButton(
                        label: s.shareBtn,
                        icon: Icons.share_outlined,
                        variant: AkButtonVariant.secondary,
                        expand: false,
                        onPressed: onShare,
                      ),
                      AkButton(
                        label: s.reportBtn,
                        icon: Icons.flag_outlined,
                        variant: AkButtonVariant.secondary,
                        expand: false,
                        onPressed: onReport,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AkSpacing.md),

          // About
          _InfoCard(
            title: s.aboutLabel,
            child: Text(worker.description.of(locale), style: textTheme.bodyMedium),
          ),
          const SizedBox(height: AkSpacing.md),

          // Services & charges
          _InfoCard(
            title: s.servicesAndCharges,
            child: Column(
              children: worker.services.map((svc) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AkSpacing.xs),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          svc.label.of(locale),
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: svc.isPrimary
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                      const SizedBox(width: AkSpacing.sm),
                      Text(
                        _chargeText(s, svc),
                        style: textTheme.bodyMedium?.copyWith(
                          color: AkColors.primaryDark,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AkSpacing.md),

          // Service areas & hours
          _InfoCard(
            title: s.serviceAreasLabel,
            child: Wrap(
              spacing: AkSpacing.xs,
              runSpacing: AkSpacing.xs,
              children: worker.serviceAreas
                  .map(
                    (area) => Chip(
                      label: Text(area.of(locale)),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: AkSpacing.md),
          _InfoCard(
            title: s.workingHoursLabel,
            child: Text(
              worker.workingHours.of(locale),
              style: textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: AkSpacing.md),

          // Work photos (mock thumbnails)
          _InfoCard(
            title: s.workPhotosLabel,
            child: Wrap(
              spacing: AkSpacing.xs,
              runSpacing: AkSpacing.xs,
              children: worker.workPhotoLabels.map((label) {
                return Container(
                  width: 132,
                  padding: const EdgeInsets.all(AkSpacing.sm),
                  decoration: BoxDecoration(
                    color: AkColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(AkSpacing.radiusSm),
                    border: Border.all(color: AkColors.border),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.photo_outlined,
                        size: 36,
                        color: AkColors.primary,
                      ),
                      const SizedBox(height: AkSpacing.xxs),
                      Text(
                        label.of(locale),
                        textAlign: TextAlign.center,
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AkSpacing.md),

          // Privacy transparency note
          Container(
            padding: const EdgeInsets.all(AkSpacing.sm),
            decoration: BoxDecoration(
              color: AkColors.surfaceMuted,
              borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
              border: Border.all(color: AkColors.border),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.shield_outlined,
                  size: 20,
                  color: AkColors.textSecondary,
                ),
                const SizedBox(width: AkSpacing.xs),
                Expanded(
                  child: Text(
                    s.privacyHiddenNotice,
                    style: textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: AkStickyBottomAction(
        caption: (!worker.callConsented || !worker.whatsappConsented)
            ? s.noContactConsentNote
            : null,
        child: Wrap(
          spacing: AkSpacing.xs,
          runSpacing: AkSpacing.xs,
          children: [
            if (worker.callConsented)
              AkButton(
                label: s.callBtn,
                icon: Icons.call_rounded,
                variant: AkButtonVariant.accent,
                expand: !worker.whatsappConsented,
                onPressed: onCall,
              ),
            if (worker.whatsappConsented)
              AkButton(
                label: s.whatsappBtn,
                icon: Icons.chat_outlined,
                variant: AkButtonVariant.primary,
                expand: !worker.callConsented,
                onPressed: onWhatsApp,
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AkSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AkSpacing.xs),
            child,
          ],
        ),
      ),
    );
  }
}
