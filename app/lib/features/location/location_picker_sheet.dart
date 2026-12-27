import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/mock/ak_mock_data.dart';
import '../../core/models/ak_models.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';

/// Location picker supporting GPS (with permission primer explaining WHY),
/// 6-digit PIN lookup, and State → District → Taluka → Village cascade
/// plus "My village is not listed" request (FR-030, SRS 12.3).
Future<AkVillage?> showAkLocationPicker(
  BuildContext context, {
  required AkVillage currentVillage,
}) {
  return showModalBottomSheet<AkVillage>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AkColors.background,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => _LocationPickerSheet(currentVillage: currentVillage),
  );
}

class _LocationPickerSheet extends StatefulWidget {
  const _LocationPickerSheet({required this.currentVillage});

  final AkVillage currentVillage;

  @override
  State<_LocationPickerSheet> createState() => _LocationPickerSheetState();
}

class _LocationPickerSheetState extends State<_LocationPickerSheet> {
  final TextEditingController _pinCtrl = TextEditingController();
  bool _showGpsPrimer = false;
  String? _pinError;
  late String _selectedDistrictId;
  late String _selectedTalukaId;
  late String _selectedVillageId;

  @override
  void initState() {
    super.initState();
    _selectedDistrictId = widget.currentVillage.districtId;
    _selectedTalukaId = widget.currentVillage.talukaId;
    _selectedVillageId = widget.currentVillage.id;
  }

  @override
  void dispose() {
    _pinCtrl.dispose();
    super.dispose();
  }

  void _lookupPin(AkCustomerStrings s) {
    final pin = _pinCtrl.text.trim();
    if (!RegExp(r'^[1-9]\d{5}$').hasMatch(pin)) {
      setState(() => _pinError = s.pinInvalidError);
      return;
    }
    final match = kMockVillages.where((v) => v.pincode == pin).toList();
    if (match.isEmpty) {
      setState(() => _pinError = s.pinNotFound);
      return;
    }
    Navigator.of(context).pop(match.first);
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final l10n = _l10nTitle(context);
    final s = AkCustomerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;

    // Distinct districts
    final districts = <String, AkLocalizedText>{};
    for (final v in kMockVillages) {
      districts[v.districtId] = v.districtName;
    }

    // Talukas in selected district
    final talukas = <String, AkLocalizedText>{};
    for (final v in kMockVillages.where((v) => v.districtId == _selectedDistrictId)) {
      talukas[v.talukaId] = v.talukaName;
    }
    if (!talukas.containsKey(_selectedTalukaId) && talukas.isNotEmpty) {
      _selectedTalukaId = talukas.keys.first;
    }

    // Villages in selected taluka
    final villages = kMockVillages
        .where((v) => v.talukaId == _selectedTalukaId)
        .toList();
    if (!villages.any((v) => v.id == _selectedVillageId) && villages.isNotEmpty) {
      _selectedVillageId = villages.first.id;
    }

    final selectedVillage = kMockVillages.firstWhere(
      (v) => v.id == _selectedVillageId,
      orElse: () => kMockVillages.first,
    );

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.9,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: ListView(
            shrinkWrap: true,
            padding: AkSpacing.screenPadding,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(s.locationPickerTitle, style: textTheme.titleLarge),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(s.close),
                  ),
                ],
              ),
              const SizedBox(height: AkSpacing.sm),

              // GPS option with just-in-time permission primer
              if (!_showGpsPrimer)
                AkButton(
                  label: s.useGpsBtn,
                  icon: Icons.my_location_rounded,
                  variant: AkButtonVariant.secondary,
                  onPressed: () => setState(() => _showGpsPrimer = true),
                )
              else
                AkPermissionPrimerCard(
                  icon: Icons.location_on_rounded,
                  title: l10n.$1,
                  body: l10n.$2,
                  allowLabel: l10n.$3,
                  onAllow: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(s.gpsSelectedMsg)),
                    );
                    Navigator.of(context).pop(kMockVillages.first);
                  },
                  onDismiss: () => setState(() => _showGpsPrimer = false),
                ),

              const SizedBox(height: AkSpacing.md),
              const Divider(),
              const SizedBox(height: AkSpacing.md),

              // PIN code lookup
              AkTextField(
                label: s.searchByPin,
                controller: _pinCtrl,
                hintText: s.pinHint,
                errorText: _pinError,
                prefixIcon: Icons.pin_drop_outlined,
                keyboardType: TextInputType.number,
                maxLength: 6,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) {
                  if (_pinError != null) setState(() => _pinError = null);
                },
              ),
              const SizedBox(height: AkSpacing.xs),
              AkButton(
                label: s.searchByPin,
                icon: Icons.search_rounded,
                variant: AkButtonVariant.accent,
                onPressed: () => _lookupPin(s),
              ),

              const SizedBox(height: AkSpacing.md),
              const Divider(),
              const SizedBox(height: AkSpacing.md),

              // State > District > Taluka > Village cascade
              Text(s.pickManuallyTitle, style: textTheme.titleSmall),
              const SizedBox(height: AkSpacing.sm),
              InputDecorator(
                decoration: InputDecoration(labelText: s.stateLabel),
                child: Text(
                  kMockVillages.first.stateName.of(locale),
                  style: textTheme.bodyLarge,
                ),
              ),
              const SizedBox(height: AkSpacing.sm),
              DropdownButtonFormField<String>(
                value: _selectedDistrictId,
                isExpanded: true,
                decoration: InputDecoration(labelText: s.districtLabel),
                items: districts.entries
                    .map(
                      (e) => DropdownMenuItem(
                        value: e.key,
                        child: Text(e.value.of(locale)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v == null) return;
                  setState(() => _selectedDistrictId = v);
                },
              ),
              const SizedBox(height: AkSpacing.sm),
              DropdownButtonFormField<String>(
                value: _selectedTalukaId,
                isExpanded: true,
                decoration: InputDecoration(labelText: s.talukaLabel),
                items: talukas.entries
                    .map(
                      (e) => DropdownMenuItem(
                        value: e.key,
                        child: Text(e.value.of(locale)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v == null) return;
                  setState(() => _selectedTalukaId = v);
                },
              ),
              const SizedBox(height: AkSpacing.sm),
              DropdownButtonFormField<String>(
                value: _selectedVillageId,
                isExpanded: true,
                decoration: InputDecoration(labelText: s.villageLabel),
                items: villages
                    .map(
                      (v) => DropdownMenuItem(
                        value: v.id,
                        child: Text('${v.name.of(locale)} (${v.pincode})'),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v == null) return;
                  setState(() => _selectedVillageId = v);
                },
              ),
              const SizedBox(height: AkSpacing.sm),
              TextButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(s.villageRequestedMsg)),
                  );
                },
                icon: const Icon(Icons.add_location_alt_outlined),
                label: Text(s.villageNotListed),
              ),
              const SizedBox(height: AkSpacing.md),
              AkButton(
                label: s.confirm,
                icon: Icons.check_rounded,
                onPressed: () => Navigator.of(context).pop(selectedVillage),
              ),
            ],
          ),
        ),
      ),
    );
  }

  (String, String, String) _l10nTitle(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    return switch (code) {
      'mr' => (
          'लोकेशन का आवश्यक आहे',
          'जवळचे कारागीर दाखवण्यासाठी फक्त अंदाजे लोकेशन वापरले जाते. तुम्ही पिन कोड किंवा गाव देखील निवडू शकता.',
          'लोकेशन परवानगी द्या',
        ),
      'hi' => (
          'लोकेशन क्यों ज़रूरी है',
          'आस-पास के कारीगर दिखाने के लिए केवल अनुमानित लोकेशन ली जाती है। आप पिन कोड या गांव भी चुन सकते हैं।',
          'लोकेशन अनुमति दें',
        ),
      _ => (
          'Why we need your location',
          'We use your approximate location only to show nearby workers. You can also enter a PIN code or choose a village.',
          'Allow location',
        ),
    };
  }
}
