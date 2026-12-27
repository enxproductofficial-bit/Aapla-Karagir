import 'package:flutter/material.dart';
import '../../core/l10n/ak_worker_strings.dart';
import '../../core/mock/ak_mock_data.dart';
import '../../core/state/ak_worker_state.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';

/// Worker Profile Management (Screen 14 in SRS 13.2, FR-017, FR-020).
/// Edits to name, photo, services, or documents show "Waiting for approval"
/// while the last approved version stays public.
/// Separate toggles for Call and WhatsApp consent with plain warning.
class WorkerProfileManageScreen extends StatelessWidget {
  const WorkerProfileManageScreen({
    super.key,
    required this.workerState,
    required this.onOpenWizard,
  });

  final AkWorkerState workerState;
  final VoidCallback onOpenWizard;

  void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final ws = AkWorkerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: workerState,
      builder: (context, _) {
        final baseVillage = kMockVillages.firstWhere(
          (v) => v.id == workerState.baseVillageId,
          orElse: () => kMockVillages.first,
        );

        return Scaffold(
          appBar: AppBar(title: Text(ws.manageTitle)),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(
              AkSpacing.md,
              AkSpacing.sm,
              AkSpacing.md,
              AkSpacing.xl,
            ),
            children: [
              // Re-approval info banner
              Container(
                padding: const EdgeInsets.all(AkSpacing.sm),
                decoration: BoxDecoration(
                  color: AkColors.infoTint,
                  borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
                  border: Border.all(
                    color: AkColors.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  ws.reapprovalInfoBanner,
                  style: textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: AkSpacing.md),

              // Services (needs re-approval)
              _ManageCard(
                title: ws.sectionServices,
                waitingApproval: workerState.isWaitingApproval('services'),
                waitingLabel: ws.waitingApprovalBadge,
                summary:
                    '${workerState.selectedSubcategoryIds.length} ${ws.summaryServicesUnit} · ${workerState.experienceYears} ${ws.experienceLabel}',
                buttonLabel: ws.editProfileBtn,
                onTap: () {
                  workerState.markItemWaitingApproval('services');
                  _snack(context, ws.savedWaitingApprovalMsg);
                },
              ),
              const SizedBox(height: AkSpacing.sm),

              // Base location & areas (live update)
              _ManageCard(
                title: ws.sectionAreas,
                waitingApproval: false,
                waitingLabel: ws.waitingApprovalBadge,
                summary:
                    '${baseVillage.displayLabel(locale)} · ${workerState.useRadiusMode ? '${workerState.travelRadiusKm} km' : '${workerState.serviceVillageIds.length} ${ws.summaryVillagesUnit}'}',
                buttonLabel: ws.editProfileBtn,
                onTap: () {
                  workerState.setDraftStep(4);
                  onOpenWizard();
                },
              ),
              const SizedBox(height: AkSpacing.sm),

              // Hours & charges (live update)
              _ManageCard(
                title: ws.sectionChargesHours,
                waitingApproval: false,
                waitingLabel: ws.waitingApprovalBadge,
                summary:
                    '${workerState.is24Hours ? ws.open24HoursLabel : '${workerState.startTime}–${workerState.endTime}'} · ₹${workerState.visitingCharge}',
                buttonLabel: ws.editProfileBtn,
                onTap: () {
                  workerState.setDraftStep(5);
                  onOpenWizard();
                },
              ),
              const SizedBox(height: AkSpacing.sm),

              // Work photos (needs re-approval)
              _ManageCard(
                title: ws.sectionPhotos,
                waitingApproval: workerState.isWaitingApproval('photo'),
                waitingLabel: ws.waitingApprovalBadge,
                summary: '${workerState.workPhotos.length} / 10 ${ws.summaryPhotosUnit}',
                buttonLabel: ws.addWorkPhotoBtn,
                onTap: () {
                  workerState.addWorkPhoto(
                    'work_photo_${workerState.workPhotos.length + 1}.jpg',
                  );
                  workerState.markItemWaitingApproval('photo');
                  _snack(context, ws.savedWaitingApprovalMsg);
                },
              ),
              const SizedBox(height: AkSpacing.sm),

              // Identity documents (needs re-approval, masked only)
              _ManageCard(
                title: ws.sectionDocuments,
                waitingApproval: workerState.isWaitingApproval('documents'),
                waitingLabel: ws.waitingApprovalBadge,
                summary:
                    '${workerState.identityDocs.length} ${ws.summaryDocsUnit} · ${ws.neverFullAadhaarNote}',
                buttonLabel: ws.uploadDocBtn,
                onTap: () {
                  workerState.addIdentityDoc(
                    'masked_id_${workerState.identityDocs.length + 1}.jpg',
                    markReapproval: true,
                  );
                  _snack(context, ws.savedWaitingApprovalMsg);
                },
              ),
              const SizedBox(height: AkSpacing.md),

              // Separate Call & WhatsApp consents
              Card(
                child: Padding(
                  padding: AkSpacing.cardPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ws.sectionConsents, style: textTheme.titleMedium),
                      const SizedBox(height: AkSpacing.xs),
                      Container(
                        padding: const EdgeInsets.all(AkSpacing.sm),
                        decoration: BoxDecoration(
                          color: AkColors.warningTint,
                          borderRadius:
                              BorderRadius.circular(AkSpacing.radiusSm),
                        ),
                        child: Text(
                          ws.dialKeepPlainNotice,
                          style: textTheme.bodySmall?.copyWith(
                            color: AkColors.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(height: AkSpacing.xs),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(ws.consentCallLabel),
                        value: workerState.callConsent,
                        onChanged: (v) {
                          workerState.updateConsents(
                            whatsappEnabled: workerState.whatsappEnabled,
                            whatsappSameAsMobile:
                                workerState.whatsappSameAsMobile,
                            whatsappNumber: workerState.whatsappNumber,
                            callConsent: v,
                            whatsappConsent: workerState.whatsappConsent,
                            isAdultDeclared: workerState.isAdultDeclared,
                          );
                          _snack(context, ws.savedLiveMsg);
                        },
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(ws.consentWhatsappLabel),
                        value: workerState.whatsappConsent,
                        onChanged: (v) {
                          workerState.updateConsents(
                            whatsappEnabled: true,
                            whatsappSameAsMobile:
                                workerState.whatsappSameAsMobile,
                            whatsappNumber: workerState.whatsappNumber,
                            callConsent: workerState.callConsent,
                            whatsappConsent: v,
                            isAdultDeclared: workerState.isAdultDeclared,
                          );
                          _snack(context, ws.savedLiveMsg);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ManageCard extends StatelessWidget {
  const _ManageCard({
    required this.title,
    required this.waitingApproval,
    required this.waitingLabel,
    required this.summary,
    required this.buttonLabel,
    required this.onTap,
  });

  final String title;
  final bool waitingApproval;
  final String waitingLabel;
  final String summary;
  final String buttonLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: AkSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: AkSpacing.xs,
              runSpacing: AkSpacing.xxs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(title, style: textTheme.titleMedium),
                if (waitingApproval)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AkColors.warningTint,
                      borderRadius: BorderRadius.circular(AkSpacing.radiusPill),
                      border: Border.all(
                        color: AkColors.accent.withValues(alpha: 0.6),
                      ),
                    ),
                    child: Text(
                      waitingLabel,
                      style: textTheme.labelSmall?.copyWith(
                        color: AkColors.warning,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(summary, style: textTheme.bodySmall),
            const SizedBox(height: AkSpacing.xs),
            AkButton(
              label: buttonLabel,
              icon: Icons.edit_outlined,
              variant: AkButtonVariant.secondary,
              expand: false,
              onPressed: onTap,
            ),
          ],
        ),
      ),
    );
  }
}
