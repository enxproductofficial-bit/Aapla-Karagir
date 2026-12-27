import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/l10n/ak_localizations.dart';
import '../../core/models/ak_models.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';

enum _LoginStep { mobile, otp, role }

/// Screen 4: Login & Registration (FR-001, FR-002, FR-005, SRS 12.1).
/// - 10-digit mobile number starting 6–9
/// - Privacy notice link in chosen language
/// - Unticked consent checkbox
/// - 6-digit OTP, 30s resend timer, 5 attempts max with remaining count
/// - Role choice: "I need a worker" / "I am a worker"
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.onAuthenticated,
    this.showAuthReasonBanner = false,
  });

  final void Function(String mobile, AkUserRole role, bool consentGiven)
      onAuthenticated;
  final bool showAuthReasonBanner;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _mobileCtrl = TextEditingController();
  _LoginStep _step = _LoginStep.mobile;
  bool _consentChecked = false;
  String? _mobileError;
  String? _consentError;
  String _otpValue = '';
  String? _otpError;
  int _attemptsLeft = 5;
  int _resendSeconds = 30;
  Timer? _resendTimer;
  AkUserRole _selectedRole = AkUserRole.customer;

  @override
  void dispose() {
    _resendTimer?.cancel();
    _mobileCtrl.dispose();
    super.dispose();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    setState(() => _resendSeconds = 30);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_resendSeconds <= 1) {
        setState(() => _resendSeconds = 0);
        timer.cancel();
      } else {
        setState(() => _resendSeconds--);
      }
    });
  }

  void _sendOtp(AkLocalizations l10n, AkCustomerStrings s) {
    final mobile = _mobileCtrl.text.trim();
    final validMobile = RegExp(r'^[6-9]\d{9}$').hasMatch(mobile);
    setState(() {
      _mobileError = validMobile ? null : l10n.mobileError;
      _consentError = _consentChecked ? null : s.consentRequiredError;
    });
    if (!validMobile || !_consentChecked) return;

    setState(() {
      _step = _LoginStep.otp;
      _otpError = null;
      _attemptsLeft = 5;
      _otpValue = '';
    });
    _startResendTimer();
  }

  void _verifyOtp(AkLocalizations l10n, AkCustomerStrings s) {
    if (_attemptsLeft <= 0) {
      setState(() => _otpError = s.otpLockedError);
      return;
    }
    if (_otpValue == '123456') {
      _resendTimer?.cancel();
      setState(() {
        _otpError = null;
        _step = _LoginStep.role;
      });
    } else {
      setState(() {
        _attemptsLeft = (_attemptsLeft - 1).clamp(0, 5);
        _otpError = _attemptsLeft == 0
            ? s.otpLockedError
            : l10n.otpErrorAttempts(_attemptsLeft);
      });
    }
  }

  void _showPrivacyNotice(BuildContext context, AkCustomerStrings s) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AkColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final textTheme = Theme.of(ctx).textTheme;
        return Padding(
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
              Text(s.privacyNoticeTitle, style: textTheme.titleLarge),
              const SizedBox(height: AkSpacing.sm),
              Text(s.privacyNoticeBody, style: textTheme.bodyMedium),
              const SizedBox(height: AkSpacing.lg),
              AkButton(
                label: s.close,
                onPressed: () => Navigator.of(ctx).pop(),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final s = AkCustomerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _step == _LoginStep.role ? s.chooseRoleTitle : s.loginTitle,
        ),
      ),
      body: ListView(
        padding: AkSpacing.screenPadding,
        children: [
          if (widget.showAuthReasonBanner) ...[
            Container(
              padding: const EdgeInsets.all(AkSpacing.sm),
              decoration: BoxDecoration(
                color: AkColors.accentTint,
                borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
                border: Border.all(
                  color: AkColors.accent.withValues(alpha: 0.6),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    color: AkColors.onAccent,
                  ),
                  const SizedBox(width: AkSpacing.xs),
                  Expanded(
                    child: Text(
                      s.loginRequiredBanner,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AkColors.onAccent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AkSpacing.md),
          ],
          if (_step == _LoginStep.mobile) ...[
            Text(
              s.loginSubtitle,
              style:
                  textTheme.bodyLarge?.copyWith(color: AkColors.textSecondary),
            ),
            const SizedBox(height: AkSpacing.lg),
            AkTextField(
              label: l10n.mobileLabel,
              controller: _mobileCtrl,
              hintText: l10n.mobileHint,
              helperText: l10n.mobileHelper,
              errorText: _mobileError,
              prefixIcon: Icons.phone_android_rounded,
              prefixText: '+91 ',
              keyboardType: TextInputType.phone,
              maxLength: 10,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (_) {
                if (_mobileError != null) {
                  setState(() => _mobileError = null);
                }
              },
            ),
            const SizedBox(height: AkSpacing.md),
            TextButton.icon(
              onPressed: () => _showPrivacyNotice(context, s),
              icon: const Icon(Icons.privacy_tip_outlined),
              label: Text(
                s.privacyNoticeLink,
                style: const TextStyle(decoration: TextDecoration.underline),
              ),
            ),
            const SizedBox(height: AkSpacing.xs),
            InkWell(
              onTap: () {
                setState(() {
                  _consentChecked = !_consentChecked;
                  if (_consentChecked) _consentError = null;
                });
              },
              borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
              child: Container(
                padding: const EdgeInsets.all(AkSpacing.sm),
                decoration: BoxDecoration(
                  color: AkColors.surface,
                  borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
                  border: Border.all(
                    color: _consentError != null
                        ? AkColors.error
                        : AkColors.border,
                    width: _consentError != null ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: _consentChecked,
                      onChanged: (v) {
                        setState(() {
                          _consentChecked = v ?? false;
                          if (_consentChecked) _consentError = null;
                        });
                      },
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(
                          s.consentCheckboxLabel,
                          style: textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_consentError != null) ...[
              const SizedBox(height: AkSpacing.xs),
              Text(
                _consentError!,
                style: textTheme.bodySmall?.copyWith(
                  color: AkColors.error,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ] else if (_step == _LoginStep.otp) ...[
            Text(
              '+91 ${_mobileCtrl.text.trim()}',
              style: textTheme.titleLarge?.copyWith(color: AkColors.primaryDark),
            ),
            const SizedBox(height: AkSpacing.xs),
            Container(
              padding: const EdgeInsets.all(AkSpacing.sm),
              decoration: BoxDecoration(
                color: AkColors.infoTint,
                borderRadius: BorderRadius.circular(AkSpacing.radiusSm),
              ),
              child: Text(
                s.otpDemoHint,
                style: textTheme.bodySmall?.copyWith(
                  color: AkColors.primaryDark,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: AkSpacing.md),
            AkOtpInput(
              label: l10n.otpLabel,
              errorText: _otpError,
              onChanged: (value) => setState(() => _otpValue = value),
              onCompleted: (value) {
                setState(() => _otpValue = value);
              },
            ),
            const SizedBox(height: AkSpacing.md),
            Wrap(
              spacing: AkSpacing.xs,
              runSpacing: AkSpacing.xs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (_resendSeconds > 0)
                  Text(
                    s.otpResendWait(_resendSeconds),
                    style: textTheme.bodyMedium?.copyWith(
                      color: AkColors.textSecondary,
                    ),
                  )
                else
                  AkButton(
                    label: s.resendOtpBtn,
                    icon: Icons.refresh_rounded,
                    variant: AkButtonVariant.secondary,
                    expand: false,
                    onPressed: () {
                      setState(() {
                        _attemptsLeft = 5;
                        _otpError = null;
                      });
                      _startResendTimer();
                    },
                  ),
                TextButton(
                  onPressed: () => setState(() => _step = _LoginStep.mobile),
                  child: Text(s.back),
                ),
              ],
            ),
            const SizedBox(height: AkSpacing.sm),
            Text(s.otpSupportHint, style: textTheme.bodySmall),
          ] else ...[
            Text(
              s.chooseRoleSubtitle,
              style:
                  textTheme.bodyLarge?.copyWith(color: AkColors.textSecondary),
            ),
            const SizedBox(height: AkSpacing.lg),
            _RoleCard(
              title: s.roleCustomerTitle,
              subtitle: s.roleCustomerSub,
              icon: Icons.search_rounded,
              selected: _selectedRole == AkUserRole.customer,
              onTap: () => setState(() => _selectedRole = AkUserRole.customer),
            ),
            const SizedBox(height: AkSpacing.sm),
            _RoleCard(
              title: s.roleWorkerTitle,
              subtitle: s.roleWorkerSub,
              icon: Icons.handyman_rounded,
              selected: _selectedRole == AkUserRole.worker,
              onTap: () => setState(() => _selectedRole = AkUserRole.worker),
            ),
          ],
        ],
      ),
      bottomNavigationBar: AkStickyBottomAction(
        child: switch (_step) {
          _LoginStep.mobile => AkButton(
              label: s.sendOtpBtn,
              icon: Icons.sms_outlined,
              onPressed: () => _sendOtp(l10n, s),
            ),
          _LoginStep.otp => AkButton(
              label: s.verifyOtpBtn,
              icon: Icons.verified_user_outlined,
              onPressed: _otpValue.length == 6
                  ? () => _verifyOtp(l10n, s)
                  : null,
            ),
          _LoginStep.role => AkButton(
              label: s.continueBtn,
              icon: Icons.arrow_forward_rounded,
              onPressed: () {
                widget.onAuthenticated(
                  _mobileCtrl.text.trim(),
                  _selectedRole,
                  _consentChecked,
                );
              },
            ),
        },
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: selected ? AkColors.primaryTint : AkColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
        side: BorderSide(
          color: selected ? AkColors.primary : AkColors.border,
          width: selected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
        child: Padding(
          padding: AkSpacing.cardPadding,
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: selected ? AkColors.primary : AkColors.accentTint,
                  borderRadius: BorderRadius.circular(AkSpacing.radiusSm),
                ),
                child: Icon(
                  icon,
                  color: selected ? AkColors.textOnDark : AkColors.onAccent,
                  size: 28,
                ),
              ),
              const SizedBox(width: AkSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(subtitle, style: textTheme.bodySmall),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? AkColors.primary : AkColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
