import 'package:flutter/material.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/l10n/ak_worker_strings.dart';
import '../../core/mock/ak_mock_data.dart';
import '../../core/models/ak_models.dart';
import '../../core/state/ak_app_state.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';
import '../location/location_picker_sheet.dart';

/// Screen 9: Customer Profile (FR-003, FR-004, FR-006).
/// Includes name, location, favourites, language, privacy, support,
/// withdraw consent, delete account, and logout (current / all devices).
class CustomerProfileScreen extends StatelessWidget {
  const CustomerProfileScreen({
    super.key,
    required this.state,
    required this.onRequestLogin,
    required this.onOpenLanguage,
    required this.onOpenGallery,
    required this.onOpenWorker,
    this.onOpenWorkerMode,
  });

  final AkAppState state;
  final VoidCallback onRequestLogin;
  final VoidCallback onOpenLanguage;
  final VoidCallback onOpenGallery;
  final ValueChanged<AkWorkerProfile> onOpenWorker;
  final VoidCallback? onOpenWorkerMode;

  void _editName(BuildContext context, AkCustomerStrings s) {
    final ctrl = TextEditingController(text: state.customerName);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.editNameTitle),
        content: AkTextField(
          label: s.nameLabel,
          controller: ctrl,
          maxLength: 80,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(s.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              if (ctrl.text.trim().length >= 2) {
                state.updateCustomerName(ctrl.text);
              }
              Navigator.of(ctx).pop();
            },
            child: Text(s.save),
          ),
        ],
      ),
    );
  }

  void _confirmAction(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    required VoidCallback onConfirm,
    bool destructive = false,
  }) {
    final s = AkCustomerStrings.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(s.cancel),
          ),
          ElevatedButton(
            style: destructive
                ? ElevatedButton.styleFrom(
                    backgroundColor: AkColors.error,
                    foregroundColor: AkColors.textOnDark,
                  )
                : null,
            onPressed: () {
              Navigator.of(ctx).pop();
              onConfirm();
            },
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }

  void _showPrivacyModal(BuildContext context, AkCustomerStrings s) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AkColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          AkSpacing.md,
          AkSpacing.md,
          AkSpacing.md,
          AkSpacing.lg + MediaQuery.paddingOf(ctx).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.privacyNoticeTitle,
              style: Theme.of(ctx).textTheme.titleLarge,
            ),
            const SizedBox(height: AkSpacing.sm),
            Text(
              s.privacyNoticeBody,
              style: Theme.of(ctx).textTheme.bodyMedium,
            ),
            const SizedBox(height: AkSpacing.lg),
            AkButton(
              label: s.close,
              onPressed: () => Navigator.of(ctx).pop(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final s = AkCustomerStrings.of(context);
    final ws = AkWorkerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;
    final favourites = state.favouriteIds
        .map(findWorkerById)
        .whereType<AkWorkerProfile>()
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(s.profileTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AkSpacing.md,
          AkSpacing.sm,
          AkSpacing.md,
          AkSpacing.xl,
        ),
        children: [
          // Identity card
          Card(
            child: Padding(
              padding: AkSpacing.cardPadding,
              child: state.isLoggedIn
                  ? Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: AkColors.primaryTint,
                          child: Text(
                            state.customerName.isNotEmpty
                                ? state.customerName.characters.first
                                : 'C',
                            style: textTheme.titleLarge?.copyWith(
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
                                state.customerName,
                                style: textTheme.titleMedium,
                              ),
                              Text(
                                '+91 ${state.mobile ?? ''}',
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () => _editName(context, s),
                          icon: const Icon(Icons.edit_outlined, size: 18),
                          label: Text(s.editBtn),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.guestTitle, style: textTheme.titleMedium),
                        const SizedBox(height: AkSpacing.xxs),
                        Text(s.guestSubtitle, style: textTheme.bodyMedium),
                        const SizedBox(height: AkSpacing.md),
                        AkButton(
                          label: s.loginCta,
                          icon: Icons.login_rounded,
                          onPressed: onRequestLogin,
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: AkSpacing.md),

          // Location & Preferences
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: Text(s.myLocation),
                  subtitle: Text(state.selectedVillage.displayLabel(locale)),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () async {
                    final picked = await showAkLocationPicker(
                      context,
                      currentVillage: state.selectedVillage,
                    );
                    if (picked != null) state.selectVillage(picked);
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.translate_rounded),
                  title: Text(s.languageSetting),
                  subtitle: Text(switch (locale.languageCode) {
                    'mr' => 'मराठी',
                    'hi' => 'हिन्दी',
                    _ => 'English',
                  }),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: onOpenLanguage,
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: Text(s.privacySettings),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showPrivacyModal(context, s),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.support_agent_rounded),
                  title: Text(s.supportHelp),
                  subtitle: Text(s.supportHours),
                ),
                if (onOpenWorkerMode != null) ...[
                  const Divider(),
                  ListTile(
                    leading: const Icon(
                      Icons.handyman_rounded,
                      color: AkColors.primary,
                    ),
                    title: Text(ws.switchToWorkerBtn),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: onOpenWorkerMode,
                  ),
                ],
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.widgets_outlined),
                  title: Text(s.componentGalleryLink),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: onOpenGallery,
                ),
              ],
            ),
          ),
          const SizedBox(height: AkSpacing.md),

          // Favourites preview
          Text(s.myFavourites, style: textTheme.titleLarge),
          const SizedBox(height: AkSpacing.xs),
          if (favourites.isEmpty)
            AkEmptyState(
              icon: Icons.favorite_border_rounded,
              title: s.myFavourites,
              subtitle: s.noFavouritesYet,
            )
          else
            ...favourites.map(
              (w) => Padding(
                padding: const EdgeInsets.only(bottom: AkSpacing.xs),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AkColors.primaryTint,
                      child: Text(w.initials),
                    ),
                    title: Text(w.name.of(locale)),
                    subtitle: Text(
                      '${w.primaryService.of(locale)} · ${w.villageLabel.of(locale)}',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => onOpenWorker(w),
                  ),
                ),
              ),
            ),

          if (state.isLoggedIn) ...[
            const SizedBox(height: AkSpacing.lg),
            AkButton(
              label: s.logoutCurrent,
              icon: Icons.logout_rounded,
              variant: AkButtonVariant.secondary,
              onPressed: () {
                state.logout();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(s.loggedOutMsg)),
                );
              },
            ),
            const SizedBox(height: AkSpacing.xs),
            AkButton(
              label: s.logoutAll,
              icon: Icons.devices_outlined,
              variant: AkButtonVariant.secondary,
              onPressed: () {
                state.logout();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(s.loggedOutMsg)),
                );
              },
            ),
            const SizedBox(height: AkSpacing.xs),
            AkButton(
              label: s.withdrawConsent,
              icon: Icons.remove_circle_outline_rounded,
              variant: AkButtonVariant.secondary,
              onPressed: () {
                _confirmAction(
                  context,
                  title: s.withdrawConsent,
                  message: s.withdrawConsentConfirm,
                  confirmLabel: s.confirm,
                  onConfirm: () {
                    state.withdrawConsentAndLogout();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(s.consentWithdrawnMsg)),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: AkSpacing.xs),
            AkButton(
              label: s.deleteAccount,
              icon: Icons.delete_outline_rounded,
              variant: AkButtonVariant.destructive,
              onPressed: () {
                _confirmAction(
                  context,
                  title: s.deleteAccount,
                  message: s.deleteAccountWarning,
                  confirmLabel: s.deleteAccount,
                  destructive: true,
                  onConfirm: () {
                    state.deleteAccount();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(s.accountDeletedMsg)),
                    );
                  },
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
