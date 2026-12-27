import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/l10n/ak_localizations.dart';
import '../../core/l10n/ak_worker_strings.dart';
import '../../core/mock/ak_mock_data.dart';
import '../../core/models/ak_models.dart';
import '../../core/state/ak_worker_state.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../core/utils/ak_validators.dart';
import '../../widgets/ak_widgets.dart';

/// 7-step Worker Registration Wizard with saved draft and SRS 12.4 validations.
/// Steps: (1) OTP, (2) Name & photo, (3) Services & experience,
/// (4) Base location & service areas, (5) Hours & charges,
/// (6) Work photos & optional masked ID docs, (7) Consent, 18+ & submit.
class WorkerRegistrationScreen extends StatefulWidget {
  const WorkerRegistrationScreen({
    super.key,
    required this.workerState,
    required this.onSubmitted,
  });

  final AkWorkerState workerState;
  final VoidCallback onSubmitted;

  @override
  State<WorkerRegistrationScreen> createState() =>
      _WorkerRegistrationScreenState();
}

class _WorkerRegistrationScreenState extends State<WorkerRegistrationScreen> {
  late final TextEditingController _mobileCtrl;
  late final TextEditingController _nameCtrl;
  late final TextEditingController _expCtrl;
  late final TextEditingController _pinCtrl;
  late final TextEditingController _addrCtrl;
  late final TextEditingController _visitCtrl;
  late final TextEditingController _svcChargeCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _waCtrl;

  String _otpValue = '';
  bool _showCameraPrimer = false;
  String? _stepError;
  late int _step;

  @override
  void initState() {
    super.initState();
    final ws = widget.workerState;
    _step = ws.draftStep;
    _mobileCtrl = TextEditingController(text: ws.mobile);
    _nameCtrl = TextEditingController(text: ws.fullName);
    _expCtrl = TextEditingController(text: ws.experienceYears.toString());
    _pinCtrl = TextEditingController(text: ws.pincode);
    _addrCtrl = TextEditingController(text: ws.privateAddress);
    _visitCtrl = TextEditingController(text: ws.visitingCharge.toString());
    _svcChargeCtrl = TextEditingController(
      text: ws.serviceChargeAmount?.toString() ?? '',
    );
    _descCtrl = TextEditingController(text: ws.description);
    _waCtrl = TextEditingController(text: ws.whatsappNumber);
  }

  @override
  void dispose() {
    _mobileCtrl.dispose();
    _nameCtrl.dispose();
    _expCtrl.dispose();
    _pinCtrl.dispose();
    _addrCtrl.dispose();
    _visitCtrl.dispose();
    _svcChargeCtrl.dispose();
    _descCtrl.dispose();
    _waCtrl.dispose();
    super.dispose();
  }

  void _goToStep(int next) {
    widget.workerState.setDraftStep(next);
    setState(() {
      _step = next;
      _stepError = null;
      _showCameraPrimer = false;
    });
  }

  void _handleNext(AkWorkerStrings ws, AkLocalizations l10n) {
    final s = widget.workerState;
    switch (_step) {
      case 1:
        if (!s.otpVerified) {
          if (!AkValidators.isValidMobile(_mobileCtrl.text)) {
            setState(() => _stepError = l10n.mobileError);
            return;
          }
          if (_otpValue != '123456') {
            setState(() => _stepError = l10n.otpErrorAttempts(4));
            return;
          }
          s.verifyStep1Otp(_mobileCtrl.text.trim());
        }
        _goToStep(2);
      case 2:
        if (!AkValidators.isValidFullName(_nameCtrl.text)) {
          setState(() => _stepError = ws.fullNameError);
          return;
        }
        if (!s.hasPhoto) {
          setState(() => _stepError = ws.photoRequiredError);
          return;
        }
        if (s.dob != null && !AkValidators.isValidDob(s.dob!)) {
          setState(() => _stepError = ws.dobUnderAgeError);
          return;
        }
        s.updatePersonalInfo(
          name: _nameCtrl.text,
          hasPhoto: s.hasPhoto,
          photoLabel: s.photoLabel,
          gender: s.gender,
          dob: s.dob,
        );
        _goToStep(3);
      case 3:
        final exp = int.tryParse(_expCtrl.text.trim());
        if (exp == null || !AkValidators.isValidExperience(exp, dob: s.dob)) {
          setState(() => _stepError = ws.experienceError);
          return;
        }
        s.setExperienceYears(exp);
        _goToStep(4);
      case 4:
        if (!AkValidators.isValidPin(_pinCtrl.text)) {
          setState(() => _stepError = AkCustomerStrings.of(context).pinInvalidError);
          return;
        }
        if (!AkValidators.isValidAddress(_addrCtrl.text)) {
          setState(() => _stepError = ws.privateAddressError);
          return;
        }
        s.updateLocation(
          baseVillageId: s.baseVillageId,
          pincode: _pinCtrl.text.trim(),
          privateAddress: _addrCtrl.text,
          useRadiusMode: s.useRadiusMode,
          travelRadiusKm: s.travelRadiusKm,
        );
        _goToStep(5);
      case 5:
        final visit = int.tryParse(_visitCtrl.text.trim());
        if (!AkValidators.isValidVisitingCharge(visit)) {
          setState(() => _stepError = ws.visitingChargeError);
          return;
        }
        final svcText = _svcChargeCtrl.text.trim();
        final svcAmt = svcText.isEmpty ? null : int.tryParse(svcText);
        if (!AkValidators.isValidServiceCharge(svcAmt)) {
          setState(() => _stepError = ws.serviceChargeOptional);
          return;
        }
        if (!AkValidators.isValidDescription(_descCtrl.text)) {
          setState(() => _stepError = ws.descriptionBlockedError);
          return;
        }
        s.updateHoursAndCharges(
          is24Hours: s.is24Hours,
          startTime: s.startTime,
          endTime: s.endTime,
          visitingCharge: visit!,
          serviceChargeType: s.serviceChargeType,
          serviceChargeAmount: svcAmt,
          description: _descCtrl.text,
        );
        _goToStep(6);
      case 6:
        _goToStep(7);
      case 7:
        if (!s.isAdultDeclared) {
          setState(() => _stepError = ws.adultDeclarationError);
          return;
        }
        if (!s.callConsent && !s.whatsappConsent) {
          setState(() => _stepError = ws.noConsentMvpWarning);
          return;
        }
        s.submitForApproval();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ws.submittedSuccessMsg)),
        );
        widget.onSubmitted();
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final l10n = AkLocalizations.of(context);
    final cs = AkCustomerStrings.of(context);
    final ws = AkWorkerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;
    final st = widget.workerState;

    final stepTitle = switch (_step) {
      1 => ws.step1Title,
      2 => ws.step2Title,
      3 => ws.step3Title,
      4 => ws.step4Title,
      5 => ws.step5Title,
      6 => ws.step6Title,
      _ => ws.step7Title,
    };

    return AnimatedBuilder(
      animation: st,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: Text(ws.regTitle)),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(
              AkSpacing.md,
              AkSpacing.sm,
              AkSpacing.md,
              AkSpacing.xl,
            ),
            children: [
              AkStepProgressBar(
                currentStep: _step,
                totalSteps: 7,
                isDraftSaved: true,
              ),
              const SizedBox(height: AkSpacing.md),
              Text(stepTitle, style: textTheme.headlineSmall),
              const SizedBox(height: AkSpacing.sm),

              if (_stepError != null) ...[
                Container(
                  padding: const EdgeInsets.all(AkSpacing.sm),
                  decoration: BoxDecoration(
                    color: AkColors.errorTint,
                    borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
                    border: Border.all(
                      color: AkColors.error.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Text(
                    _stepError!,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AkColors.error,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: AkSpacing.md),
              ],

              switch (_step) {
                1 => _buildStep1Otp(l10n, cs, ws, st),
                2 => _buildStep2Personal(context, l10n, ws, st),
                3 => _buildStep3Services(locale, ws, st),
                4 => _buildStep4Location(locale, cs, ws, st),
                5 => _buildStep5HoursCharges(ws, st),
                6 => _buildStep6PhotosDocs(l10n, ws, st),
                _ => _buildStep7ConsentSubmit(locale, ws, st),
              },

              if (_step > 1) ...[
                const SizedBox(height: AkSpacing.md),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => _goToStep(_step - 1),
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: Text(ws.previousStep),
                  ),
                ),
              ],
            ],
          ),
          bottomNavigationBar: AkStickyBottomAction(
            child: AkButton(
              label: _step == 7 ? ws.submitProfile : ws.saveAndContinue,
              icon: _step == 7
                  ? Icons.send_rounded
                  : Icons.arrow_forward_rounded,
              onPressed: () => _handleNext(ws, l10n),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStep1Otp(
    AkLocalizations l10n,
    AkCustomerStrings cs,
    AkWorkerStrings ws,
    AkWorkerState st,
  ) {
    if (st.otpVerified) {
      return Card(
        child: Padding(
          padding: AkSpacing.cardPadding,
          child: Row(
            children: [
              const Icon(Icons.verified_rounded, color: AkColors.success, size: 28),
              const SizedBox(width: AkSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(ws.otpVerifiedBadge),
                    Text('+91 ${st.mobile}', style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AkTextField(
          label: l10n.mobileLabel,
          controller: _mobileCtrl,
          prefixText: '+91 ',
          prefixIcon: Icons.phone_android_rounded,
          keyboardType: TextInputType.phone,
          maxLength: 10,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        const SizedBox(height: AkSpacing.sm),
        Text(cs.otpDemoHint, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: AkSpacing.sm),
        AkOtpInput(
          label: l10n.otpLabel,
          onChanged: (v) => _otpValue = v,
        ),
      ],
    );
  }

  Widget _buildStep2Personal(
    BuildContext context,
    AkLocalizations l10n,
    AkWorkerStrings ws,
    AkWorkerState st,
  ) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AkTextField(
          label: ws.fullNameLabel,
          controller: _nameCtrl,
          maxLength: 80,
          prefixIcon: Icons.person_outline_rounded,
        ),
        const SizedBox(height: AkSpacing.md),
        Text(ws.profilePhotoLabel, style: textTheme.titleSmall),
        const SizedBox(height: 4),
        Text(ws.photoRuleHint, style: textTheme.bodySmall),
        const SizedBox(height: AkSpacing.xs),
        if (_showCameraPrimer)
          AkPermissionPrimerCard(
            icon: Icons.photo_camera_rounded,
            title: l10n.cameraPrimerTitle,
            body: l10n.cameraPrimerBody,
            allowLabel: l10n.cameraPrimerAllow,
            onAllow: () {
              st.updatePersonalInfo(
                name: _nameCtrl.text,
                hasPhoto: true,
                photoLabel: 'worker_portrait.jpg (280 KB)',
                gender: st.gender,
                dob: st.dob,
              );
              setState(() => _showCameraPrimer = false);
            },
            onDismiss: () => setState(() => _showCameraPrimer = false),
          )
        else
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AkColors.primaryTint,
                child: Icon(
                  st.hasPhoto ? Icons.check_circle_rounded : Icons.add_a_photo_outlined,
                  color: st.hasPhoto ? AkColors.success : AkColors.primary,
                ),
              ),
              title: Text(st.hasPhoto ? st.photoLabel : ws.addPhotoBtn),
              trailing: TextButton(
                onPressed: () => setState(() => _showCameraPrimer = true),
                child: Text(ws.addPhotoBtn),
              ),
            ),
          ),
        const SizedBox(height: AkSpacing.md),
        Text(ws.genderOptionalLabel, style: textTheme.titleSmall),
        const SizedBox(height: AkSpacing.xs),
        Wrap(
          spacing: AkSpacing.xs,
          runSpacing: AkSpacing.xs,
          children: [
            for (final g in [
              ('female', ws.genderFemale),
              ('male', ws.genderMale),
              ('other', ws.genderOther),
              ('prefer_not_to_say', ws.genderPreferNot),
            ])
              ChoiceChip(
                label: Text(g.$2),
                selected: st.gender == g.$1,
                onSelected: (_) => st.updatePersonalInfo(
                  name: _nameCtrl.text,
                  hasPhoto: st.hasPhoto,
                  photoLabel: st.photoLabel,
                  gender: g.$1,
                  dob: st.dob,
                ),
              ),
          ],
        ),
        const SizedBox(height: AkSpacing.md),
        Text(ws.dobOptionalLabel, style: textTheme.titleSmall),
        const SizedBox(height: AkSpacing.xs),
        AkButton(
          label: st.dob == null
              ? ws.dobPickBtn
              : '${st.dob!.day}/${st.dob!.month}/${st.dob!.year}',
          icon: Icons.calendar_today_outlined,
          variant: AkButtonVariant.secondary,
          expand: false,
          onPressed: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: DateTime(1992, 6, 15),
              firstDate: DateTime(1945),
              lastDate: DateTime.now(),
            );
            if (picked != null) {
              st.updatePersonalInfo(
                name: _nameCtrl.text,
                hasPhoto: st.hasPhoto,
                photoLabel: st.photoLabel,
                gender: st.gender,
                dob: picked,
              );
              if (!AkValidators.isValidDob(picked)) {
                setState(() => _stepError = ws.dobUnderAgeError);
              } else {
                setState(() => _stepError = null);
              }
            }
          },
        ),
      ],
    );
  }

  Widget _buildStep3Services(
    Locale locale,
    AkWorkerStrings ws,
    AkWorkerState st,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final availableSubs = kServiceCategories
        .where((c) => st.selectedCategoryIds.contains(c.id))
        .expand((c) => c.subcategories)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(ws.pickCategoriesHint, style: textTheme.titleSmall),
        const SizedBox(height: AkSpacing.xs),
        Wrap(
          spacing: AkSpacing.xs,
          runSpacing: AkSpacing.xs,
          children: kServiceCategories.map((c) {
            return FilterChip(
              label: Text(c.name.of(locale)),
              selected: st.selectedCategoryIds.contains(c.id),
              onSelected: (_) => st.toggleCategory(c.id),
            );
          }).toList(),
        ),
        const SizedBox(height: AkSpacing.md),
        Text(ws.pickSubcategoriesHint, style: textTheme.titleSmall),
        const SizedBox(height: AkSpacing.xs),
        Wrap(
          spacing: AkSpacing.xs,
          runSpacing: AkSpacing.xs,
          children: availableSubs.map((sub) {
            final selected = st.selectedSubcategoryIds.contains(sub.id);
            final isPrimary = st.primarySubcategoryId == sub.id;
            return FilterChip(
              label: Text(
                isPrimary
                    ? '${sub.name.of(locale)} (${ws.markPrimaryLabel})'
                    : sub.name.of(locale),
              ),
              selected: selected,
              onSelected: (_) => st.toggleSubcategory(sub.id),
            );
          }).toList(),
        ),
        const SizedBox(height: AkSpacing.sm),
        DropdownButtonFormField<String>(
          value: st.selectedSubcategoryIds.contains(st.primarySubcategoryId)
              ? st.primarySubcategoryId
              : st.selectedSubcategoryIds.first,
          isExpanded: true,
          decoration: InputDecoration(labelText: ws.markPrimaryLabel),
          items: availableSubs
              .where((s) => st.selectedSubcategoryIds.contains(s.id))
              .map(
                (s) => DropdownMenuItem(
                  value: s.id,
                  child: Text(s.name.of(locale)),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) st.setPrimarySubcategory(v);
          },
        ),
        const SizedBox(height: AkSpacing.md),
        AkTextField(
          label: ws.experienceLabel,
          controller: _expCtrl,
          keyboardType: TextInputType.number,
          maxLength: 2,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
      ],
    );
  }

  Widget _buildStep4Location(
    Locale locale,
    AkCustomerStrings cs,
    AkWorkerStrings ws,
    AkWorkerState st,
  ) {
    final village = kMockVillages.firstWhere(
      (v) => v.id == st.baseVillageId,
      orElse: () => kMockVillages.first,
    );
    final pinMismatch = AkValidators.isValidPin(_pinCtrl.text) &&
        _pinCtrl.text.trim() != village.pincode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          value: st.baseVillageId,
          isExpanded: true,
          decoration: InputDecoration(labelText: ws.baseLocationLabel),
          items: kMockVillages
              .map(
                (v) => DropdownMenuItem(
                  value: v.id,
                  child: Text(
                    '${v.name.of(locale)}, ${v.talukaName.of(locale)} (${v.pincode})',
                  ),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v == null) return;
            st.updateLocation(
              baseVillageId: v,
              pincode: _pinCtrl.text,
              privateAddress: _addrCtrl.text,
              useRadiusMode: st.useRadiusMode,
              travelRadiusKm: st.travelRadiusKm,
            );
          },
        ),
        const SizedBox(height: AkSpacing.sm),
        AkTextField(
          label: cs.searchByPin,
          controller: _pinCtrl,
          keyboardType: TextInputType.number,
          maxLength: 6,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (_) => setState(() {}),
        ),
        if (pinMismatch) ...[
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(AkSpacing.xs),
            decoration: BoxDecoration(
              color: AkColors.warningTint,
              borderRadius: BorderRadius.circular(AkSpacing.radiusSm),
            ),
            child: Text(ws.pinMismatchWarning),
          ),
        ],
        const SizedBox(height: AkSpacing.md),
        AkTextField(
          label: ws.privateAddressLabel,
          controller: _addrCtrl,
          hintText: ws.privateAddressHint,
          maxLines: 2,
          maxLength: 250,
        ),
        const SizedBox(height: AkSpacing.md),
        Wrap(
          spacing: AkSpacing.xs,
          runSpacing: AkSpacing.xs,
          children: [
            ChoiceChip(
              label: Text(ws.serviceAreasModeRadius),
              selected: st.useRadiusMode,
              onSelected: (_) => st.updateLocation(
                baseVillageId: st.baseVillageId,
                pincode: _pinCtrl.text,
                privateAddress: _addrCtrl.text,
                useRadiusMode: true,
                travelRadiusKm: st.travelRadiusKm,
              ),
            ),
            ChoiceChip(
              label: Text(ws.serviceAreasModeVillages),
              selected: !st.useRadiusMode,
              onSelected: (_) => st.updateLocation(
                baseVillageId: st.baseVillageId,
                pincode: _pinCtrl.text,
                privateAddress: _addrCtrl.text,
                useRadiusMode: false,
                travelRadiusKm: st.travelRadiusKm,
              ),
            ),
          ],
        ),
        const SizedBox(height: AkSpacing.sm),
        if (st.useRadiusMode)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${ws.travelRadiusLabel}: ${st.travelRadiusKm} km'),
              Slider(
                value: st.travelRadiusKm.toDouble(),
                min: 1,
                max: 50,
                divisions: 49,
                label: '${st.travelRadiusKm} km',
                onChanged: (v) => st.updateLocation(
                  baseVillageId: st.baseVillageId,
                  pincode: _pinCtrl.text,
                  privateAddress: _addrCtrl.text,
                  useRadiusMode: true,
                  travelRadiusKm: v.round(),
                ),
              ),
            ],
          )
        else
          Wrap(
            spacing: AkSpacing.xs,
            runSpacing: AkSpacing.xs,
            children: kMockVillages.map((v) {
              return FilterChip(
                label: Text(v.name.of(locale)),
                selected: st.serviceVillageIds.contains(v.id),
                onSelected: (_) => st.toggleServiceVillage(v.id),
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildStep5HoursCharges(AkWorkerStrings ws, AkWorkerState st) {
    final dayLabels = ws.dayShortList.split(',');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(ws.workingDaysLabel, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: AkSpacing.xs),
        Wrap(
          spacing: AkSpacing.xs,
          runSpacing: AkSpacing.xs,
          children: List.generate(7, (i) {
            return FilterChip(
              label: Text(dayLabels[i]),
              selected: st.workingDays.contains(i),
              onSelected: (_) => st.toggleWorkingDay(i),
            );
          }),
        ),
        const SizedBox(height: AkSpacing.xs),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(ws.open24HoursLabel),
          value: st.is24Hours,
          onChanged: (v) => st.updateHoursAndCharges(
            is24Hours: v,
            startTime: st.startTime,
            endTime: st.endTime,
            visitingCharge: st.visitingCharge,
            serviceChargeType: st.serviceChargeType,
            serviceChargeAmount: st.serviceChargeAmount,
            description: _descCtrl.text,
          ),
        ),
        if (!st.is24Hours)
          Wrap(
            spacing: AkSpacing.md,
            runSpacing: AkSpacing.xs,
            children: [
              Chip(label: Text('${ws.startTimeLabel}: ${st.startTime}')),
              Chip(label: Text('${ws.endTimeLabel}: ${st.endTime}')),
            ],
          ),
        const SizedBox(height: AkSpacing.md),
        AkTextField(
          label: ws.visitingChargeLabel,
          controller: _visitCtrl,
          hintText: ws.visitingChargeHint,
          keyboardType: TextInputType.number,
          prefixText: '₹ ',
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        const SizedBox(height: AkSpacing.md),
        Text(ws.serviceChargeOptional, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: AkSpacing.xs),
        Wrap(
          spacing: AkSpacing.xs,
          runSpacing: AkSpacing.xs,
          children: [
            ChoiceChip(
              label: Text(ws.chargeTypeFixed),
              selected: st.serviceChargeType == AkChargeType.fixed,
              onSelected: (_) => st.updateHoursAndCharges(
                is24Hours: st.is24Hours,
                startTime: st.startTime,
                endTime: st.endTime,
                visitingCharge: st.visitingCharge,
                serviceChargeType: AkChargeType.fixed,
                serviceChargeAmount: int.tryParse(_svcChargeCtrl.text),
                description: _descCtrl.text,
              ),
            ),
            ChoiceChip(
              label: Text(ws.chargeTypeFrom),
              selected: st.serviceChargeType == AkChargeType.startingFrom,
              onSelected: (_) => st.updateHoursAndCharges(
                is24Hours: st.is24Hours,
                startTime: st.startTime,
                endTime: st.endTime,
                visitingCharge: st.visitingCharge,
                serviceChargeType: AkChargeType.startingFrom,
                serviceChargeAmount: int.tryParse(_svcChargeCtrl.text),
                description: _descCtrl.text,
              ),
            ),
            ChoiceChip(
              label: Text(ws.chargeTypeInspection),
              selected: st.serviceChargeType == AkChargeType.onInspection,
              onSelected: (_) => st.updateHoursAndCharges(
                is24Hours: st.is24Hours,
                startTime: st.startTime,
                endTime: st.endTime,
                visitingCharge: st.visitingCharge,
                serviceChargeType: AkChargeType.onInspection,
                serviceChargeAmount: null,
                description: _descCtrl.text,
              ),
            ),
          ],
        ),
        if (st.serviceChargeType != AkChargeType.onInspection) ...[
          const SizedBox(height: AkSpacing.xs),
          AkTextField(
            label: ws.serviceChargeOptional,
            controller: _svcChargeCtrl,
            keyboardType: TextInputType.number,
            prefixText: '₹ ',
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
        ],
        const SizedBox(height: AkSpacing.md),
        AkTextField(
          label: ws.descriptionLabel,
          controller: _descCtrl,
          hintText: ws.descriptionHint,
          maxLines: 3,
          maxLength: 500,
        ),
      ],
    );
  }

  Widget _buildStep6PhotosDocs(
    AkLocalizations l10n,
    AkWorkerStrings ws,
    AkWorkerState st,
  ) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(ws.workPhotosTitle, style: textTheme.titleSmall),
        Text(ws.workPhotosHint, style: textTheme.bodySmall),
        const SizedBox(height: AkSpacing.xs),
        ...st.workPhotos.asMap().entries.map(
              (entry) => Card(
                child: ListTile(
                  leading: const Icon(Icons.photo_outlined, color: AkColors.primary),
                  title: Text(entry.value),
                  trailing: TextButton(
                    onPressed: () => st.removeWorkPhoto(entry.key),
                    child: Text(ws.removeLabel),
                  ),
                ),
              ),
            ),
        const SizedBox(height: AkSpacing.xs),
        AkButton(
          label: ws.addWorkPhotoBtn,
          icon: Icons.add_photo_alternate_outlined,
          variant: AkButtonVariant.secondary,
          expand: false,
          onPressed: st.workPhotos.length < 10
              ? () => st.addWorkPhoto('work_photo_${st.workPhotos.length + 1}.jpg')
              : null,
        ),
        const SizedBox(height: AkSpacing.lg),
        const Divider(),
        const SizedBox(height: AkSpacing.md),
        Text(ws.identityDocsTitle, style: textTheme.titleSmall),
        const SizedBox(height: AkSpacing.xs),
        Container(
          padding: const EdgeInsets.all(AkSpacing.sm),
          decoration: BoxDecoration(
            color: AkColors.infoTint,
            borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
            border: Border.all(color: AkColors.primary.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(ws.maskedAadhaarNotice, style: textTheme.bodyMedium),
              const SizedBox(height: 4),
              Text(
                ws.neverFullAadhaarNote,
                style: textTheme.bodySmall?.copyWith(
                  color: AkColors.primaryDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AkSpacing.sm),
        ...st.identityDocs.asMap().entries.map(
              (entry) => Card(
                child: ListTile(
                  leading: const Icon(Icons.shield_outlined, color: AkColors.success),
                  title: Text(entry.value),
                  trailing: TextButton(
                    onPressed: () => st.removeIdentityDoc(entry.key),
                    child: Text(ws.removeLabel),
                  ),
                ),
              ),
            ),
        const SizedBox(height: AkSpacing.xs),
        AkButton(
          label: ws.uploadDocBtn,
          icon: Icons.upload_file_outlined,
          variant: AkButtonVariant.secondary,
          expand: false,
          onPressed: () => st.addIdentityDoc(
            'masked_id_copy_${st.identityDocs.length + 1}.jpg',
          ),
        ),
      ],
    );
  }

  Widget _buildStep7ConsentSubmit(
    Locale locale,
    AkWorkerStrings ws,
    AkWorkerState st,
  ) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Plain warning about phone number visibility
        Container(
          padding: const EdgeInsets.all(AkSpacing.sm),
          decoration: BoxDecoration(
            color: AkColors.warningTint,
            borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
            border: Border.all(color: AkColors.accent.withValues(alpha: 0.6)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.warning_amber_rounded, color: AkColors.warning),
              const SizedBox(width: AkSpacing.xs),
              Expanded(
                child: Text(ws.dialKeepPlainNotice, style: textTheme.bodyMedium),
              ),
            ],
          ),
        ),
        const SizedBox(height: AkSpacing.md),

        // WhatsApp availability & number
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(ws.hasWhatsappToggle),
          value: st.whatsappEnabled,
          onChanged: (v) => st.updateConsents(
            whatsappEnabled: v,
            whatsappSameAsMobile: st.whatsappSameAsMobile,
            whatsappNumber: _waCtrl.text,
            callConsent: st.callConsent,
            whatsappConsent: v ? st.whatsappConsent : false,
            isAdultDeclared: st.isAdultDeclared,
          ),
        ),
        if (st.whatsappEnabled) ...[
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: st.whatsappSameAsMobile,
            title: Text(ws.sameAsMobileLabel),
            onChanged: (v) => st.updateConsents(
              whatsappEnabled: st.whatsappEnabled,
              whatsappSameAsMobile: v ?? true,
              whatsappNumber: _waCtrl.text,
              callConsent: st.callConsent,
              whatsappConsent: st.whatsappConsent,
              isAdultDeclared: st.isAdultDeclared,
            ),
          ),
          if (!st.whatsappSameAsMobile)
            AkTextField(
              label: ws.whatsappNumberLabel,
              controller: _waCtrl,
              prefixText: '+91 ',
              keyboardType: TextInputType.phone,
              maxLength: 10,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
        ],
        const SizedBox(height: AkSpacing.sm),

        // Separate Call consent (explicit, unticked in fresh draft)
        Card(
          child: CheckboxListTile(
            value: st.callConsent,
            title: Text(ws.consentCallLabel),
            onChanged: (v) => st.updateConsents(
              whatsappEnabled: st.whatsappEnabled,
              whatsappSameAsMobile: st.whatsappSameAsMobile,
              whatsappNumber: _waCtrl.text,
              callConsent: v ?? false,
              whatsappConsent: st.whatsappConsent,
              isAdultDeclared: st.isAdultDeclared,
            ),
          ),
        ),
        const SizedBox(height: AkSpacing.xs),

        // Separate WhatsApp consent
        if (st.whatsappEnabled)
          Card(
            child: CheckboxListTile(
              value: st.whatsappConsent,
              title: Text(ws.consentWhatsappLabel),
              onChanged: (v) => st.updateConsents(
                whatsappEnabled: st.whatsappEnabled,
                whatsappSameAsMobile: st.whatsappSameAsMobile,
                whatsappNumber: _waCtrl.text,
                callConsent: st.callConsent,
                whatsappConsent: v ?? false,
                isAdultDeclared: st.isAdultDeclared,
              ),
            ),
          ),
        if (!st.callConsent && !st.whatsappConsent) ...[
          const SizedBox(height: AkSpacing.xs),
          Text(
            ws.noConsentMvpWarning,
            style: textTheme.bodySmall?.copyWith(color: AkColors.error),
          ),
        ],
        const SizedBox(height: AkSpacing.sm),

        // Mandatory 18+ declaration
        Card(
          child: CheckboxListTile(
            value: st.isAdultDeclared,
            title: Text(ws.adultDeclarationLabel),
            onChanged: (v) => st.updateConsents(
              whatsappEnabled: st.whatsappEnabled,
              whatsappSameAsMobile: st.whatsappSameAsMobile,
              whatsappNumber: _waCtrl.text,
              callConsent: st.callConsent,
              whatsappConsent: st.whatsappConsent,
              isAdultDeclared: v ?? false,
            ),
          ),
        ),
        const SizedBox(height: AkSpacing.md),

        // Quick review summary
        Card(
          child: Padding(
            padding: AkSpacing.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ws.reviewSummaryTitle, style: textTheme.titleMedium),
                const SizedBox(height: AkSpacing.xs),
                Text('${ws.fullNameLabel}: ${st.fullName}'),
                Text('${ws.experienceLabel}: ${st.experienceYears}'),
                Text('${ws.visitingChargeLabel}: ₹${st.visitingCharge}'),
                Text(
                  '${ws.workPhotosTitle}: ${st.workPhotos.length} · ${ws.identityDocsTitle}: ${st.identityDocs.length}',
                ),
                Text(
                  '${ws.baseLocationLabel}: ${kMockVillages.firstWhere((v) => v.id == st.baseVillageId, orElse: () => kMockVillages.first).name.of(locale)}',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
