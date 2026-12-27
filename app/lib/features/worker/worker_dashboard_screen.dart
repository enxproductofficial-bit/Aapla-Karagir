import 'package:flutter/material.dart';
import '../../core/l10n/ak_localizations.dart';
import '../../core/l10n/ak_worker_strings.dart';
import '../../core/models/ak_models.dart';
import '../../core/state/ak_worker_state.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';

/// Worker Dashboard (Screen 12 in SRS 13.2).
/// Displays Available / Not available switch, ALL 7 profile states (with demo
/// switcher), profile views, call taps, WhatsApp taps, edit & share actions.
/// Strictly omits bookings, ratings, reviews, earnings, and push alerts.
class WorkerDashboardScreen extends StatelessWidget {
  const WorkerDashboardScreen({
    super.key,
    required this.workerState,
    required this.onOpenRegistration,
    required this.onOpenProfileManage,
    required this.onSwitchToCustomer,
  });

  final AkWorkerState workerState;
  final VoidCallback onOpenRegistration;
  final VoidCallback onOpenProfileManage;
  final VoidCallback onSwitchToCustomer;

  String _statusDesc(AkWorkerStrings ws, AkProfileStatus st) => switch (st) {
        AkProfileStatus.draft => ws.stateDraftDesc,
        AkProfileStatus.pending => ws.statePendingDesc,
        AkProfileStatus.changesRequested => ws.stateChangesDesc,
        AkProfileStatus.approved => ws.stateApprovedDesc,
        AkProfileStatus.rejected => ws.stateRejectedDesc,
        AkProfileStatus.paused => ws.statePausedDesc,
        AkProfileStatus.suspended => ws.stateSuspendedDesc,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final ws = AkWorkerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: workerState,
      builder: (context, _) {
        final isApproved = workerState.profileStatus == AkProfileStatus.approved;
        final isPaused = workerState.profileStatus == AkProfileStatus.paused;
        final isSuspended =
            workerState.profileStatus == AkProfileStatus.suspended;
        final isAvailable = workerState.availability == AkAvailability.available;

        return Scaffold(
          appBar: AppBar(
            title: Text(ws.dashTitle),
            actions: [
              TextButton.icon(
                onPressed: onSwitchToCustomer,
                icon: const Icon(Icons.swap_horiz_rounded),
                label: Text(ws.switchToCustomerBtn),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(
              AkSpacing.md,
              AkSpacing.sm,
              AkSpacing.md,
              AkSpacing.xl,
            ),
            children: [
              // Profile status banner (all 7 SRS 12.4 states)
              Card(
                child: Padding(
                  padding: AkSpacing.cardPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: AkSpacing.xs,
                        runSpacing: AkSpacing.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            workerState.fullName,
                            style: textTheme.headlineSmall,
                          ),
                          AkStatusBadge(status: workerState.profileStatus),
                        ],
                      ),
                      const SizedBox(height: AkSpacing.xs),
                      Text(
                        workerState.workerCode,
                        style: textTheme.bodySmall,
                      ),
                      const SizedBox(height: AkSpacing.xs),
                      Text(
                        _statusDesc(ws, workerState.profileStatus),
                        style: textTheme.bodyMedium,
                      ),
                      if (isApproved) ...[
                        const SizedBox(height: AkSpacing.sm),
                        AkVerificationBadge(
                          level: workerState.verificationLevel,
                          showDisclaimer: true,
                        ),
                      ],
                      if (workerState.profileStatus == AkProfileStatus.draft) ...[
                        const SizedBox(height: AkSpacing.sm),
                        AkButton(
                          label: ws.resumeDraftBtn,
                          icon: Icons.edit_note_rounded,
                          onPressed: onOpenRegistration,
                        ),
                      ] else if (workerState.profileStatus ==
                          AkProfileStatus.changesRequested) ...[
                        const SizedBox(height: AkSpacing.sm),
                        AkButton(
                          label: ws.resubmitBtn,
                          icon: Icons.edit_rounded,
                          onPressed: onOpenRegistration,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AkSpacing.md),

              // Availability switch (Available / Not available ONLY in MVP)
              Card(
                child: SwitchListTile(
                  title: Text(
                    ws.availabilitySwitchTitle,
                    style: textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    isAvailable ? ws.availableSub : ws.notAvailableSub,
                  ),
                  value: isAvailable,
                  onChanged: isApproved
                      ? (v) => workerState.setAvailability(
                            v
                                ? AkAvailability.available
                                : AkAvailability.notAvailable,
                          )
                      : null,
                  secondary: Icon(
                    isAvailable
                        ? Icons.check_circle_rounded
                        : Icons.pause_circle_rounded,
                    color: isAvailable
                        ? AkColors.success
                        : AkColors.textSecondary,
                    size: 32,
                  ),
                ),
              ),
              const SizedBox(height: AkSpacing.md),

              // Metrics: Profile views, Call taps, WhatsApp taps
              // Wraps cleanly on 320dp width or 200% text scale.
              LayoutBuilder(
                builder: (context, constraints) {
                  final scale = MediaQuery.textScalerOf(context).scale(1);
                  final metrics = [
                    _MetricCard(
                      icon: Icons.visibility_outlined,
                      label: ws.profileViewsLabel,
                      value: workerState.profileViews.toString(),
                    ),
                    _MetricCard(
                      icon: Icons.call_outlined,
                      label: ws.callTapsLabel,
                      value: workerState.callTaps.toString(),
                    ),
                    _MetricCard(
                      icon: Icons.chat_outlined,
                      label: ws.whatsappTapsLabel,
                      value: workerState.whatsappTaps.toString(),
                    ),
                  ];
                  if (constraints.maxWidth < 360 || scale >= 1.5) {
                    return Column(
                      children: metrics
                          .map(
                            (m) => Padding(
                              padding: const EdgeInsets.only(bottom: AkSpacing.xs),
                              child: SizedBox(width: double.infinity, child: m),
                            ),
                          )
                          .toList(),
                    );
                  }
                  return Row(
                    children: [
                      Expanded(child: metrics[0]),
                      const SizedBox(width: AkSpacing.xs),
                      Expanded(child: metrics[1]),
                      const SizedBox(width: AkSpacing.xs),
                      Expanded(child: metrics[2]),
                    ],
                  );
                },
              ),
              const SizedBox(height: AkSpacing.xxs),
              Text(ws.tapDisclaimer, style: textTheme.bodySmall),
              const SizedBox(height: AkSpacing.md),

              // Actions
              AkButton(
                label: ws.editProfileBtn,
                icon: Icons.edit_outlined,
                variant: AkButtonVariant.primary,
                onPressed: isSuspended
                    ? () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(ws.suspendedEditBlocked)),
                        );
                      }
                    : onOpenProfileManage,
              ),
              const SizedBox(height: AkSpacing.xs),
              AkButton(
                label: ws.shareProfileBtn,
                icon: Icons.share_outlined,
                variant: AkButtonVariant.accent,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${ws.shareProfileBtn}: aaplakaragir.in/w/${workerState.workerCode}',
                      ),
                    ),
                  );
                },
              ),
              if (isApproved || isPaused) ...[
                const SizedBox(height: AkSpacing.xs),
                AkButton(
                  label: isPaused
                      ? ws.reactivateProfileBtn
                      : ws.pauseProfileBtn,
                  icon: isPaused
                      ? Icons.play_circle_outline_rounded
                      : Icons.pause_circle_outline_rounded,
                  variant: AkButtonVariant.secondary,
                  onPressed: workerState.togglePauseProfile,
                ),
              ],
              const SizedBox(height: AkSpacing.lg),

              // Demo state switcher (all 7 SRS 12.4 states)
              Card(
                color: AkColors.surfaceMuted,
                child: Padding(
                  padding: AkSpacing.cardPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ws.demoStatusSwitcher,
                        style: textTheme.titleSmall,
                      ),
                      const SizedBox(height: AkSpacing.xs),
                      Wrap(
                        spacing: AkSpacing.xs,
                        runSpacing: AkSpacing.xs,
                        children: AkProfileStatus.values.map((st) {
                          final label = switch (st) {
                            AkProfileStatus.draft => l10n.statusDraft,
                            AkProfileStatus.pending => l10n.statusPending,
                            AkProfileStatus.changesRequested =>
                              l10n.statusChangesRequested,
                            AkProfileStatus.approved => l10n.statusApproved,
                            AkProfileStatus.rejected => l10n.statusRejected,
                            AkProfileStatus.paused => l10n.statusPaused,
                            AkProfileStatus.suspended => l10n.statusSuspended,
                          };
                          return ChoiceChip(
                            label: Text(label),
                            selected: workerState.profileStatus == st,
                            onSelected: (_) => workerState.setDemoStatus(st),
                          );
                        }).toList(),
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

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AkSpacing.sm),
        child: Column(
          children: [
            Icon(icon, color: AkColors.primary, size: 22),
            const SizedBox(height: 4),
            Text(
              value,
              style: textTheme.headlineSmall?.copyWith(
                color: AkColors.primaryDark,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
