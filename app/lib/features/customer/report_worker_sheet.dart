import 'package:flutter/material.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/models/ak_models.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';

/// Basic Report a Worker modal sheet (FR-039, SRS 12.5 & 12.8).
/// Requires a reason, and for "Other" requires at least 20 characters.
Future<(AkReportReason, String)?> showAkReportWorkerSheet(
  BuildContext context, {
  required String workerName,
}) {
  return showModalBottomSheet<(AkReportReason, String)>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AkColors.background,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => _ReportWorkerSheet(workerName: workerName),
  );
}

class _ReportWorkerSheet extends StatefulWidget {
  const _ReportWorkerSheet({required this.workerName});

  final String workerName;

  @override
  State<_ReportWorkerSheet> createState() => _ReportWorkerSheetState();
}

class _ReportWorkerSheetState extends State<_ReportWorkerSheet> {
  final TextEditingController _detailsCtrl = TextEditingController();
  AkReportReason _reason = AkReportReason.wrongProfile;
  String? _error;

  @override
  void dispose() {
    _detailsCtrl.dispose();
    super.dispose();
  }

  String _reasonLabel(AkCustomerStrings s, AkReportReason r) => switch (r) {
        AkReportReason.fraud => s.reasonFraud,
        AkReportReason.misbehaviour => s.reasonMisbehaviour,
        AkReportReason.overcharging => s.reasonOvercharging,
        AkReportReason.poorWork => s.reasonPoorWork,
        AkReportReason.wrongProfile => s.reasonWrongProfile,
        AkReportReason.privacy => s.reasonPrivacy,
        AkReportReason.other => s.reasonOther,
      };

  void _submit(AkCustomerStrings s) {
    final details = _detailsCtrl.text.trim();
    if (_reason == AkReportReason.other && details.length < 20) {
      setState(() => _error = s.reportOtherMinError);
      return;
    }
    Navigator.of(context).pop((_reason, details));
  }

  @override
  Widget build(BuildContext context) {
    final s = AkCustomerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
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
                  child: Text(s.reportTitle, style: textTheme.titleLarge),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(s.close),
                ),
              ],
            ),
            Text(
              '${widget.workerName} · ${s.reportSubtitle}',
              style: textTheme.bodyMedium?.copyWith(
                color: AkColors.textSecondary,
              ),
            ),
            const SizedBox(height: AkSpacing.sm),
            Wrap(
              spacing: AkSpacing.xs,
              runSpacing: AkSpacing.xs,
              children: AkReportReason.values.map((r) {
                return ChoiceChip(
                  label: Text(_reasonLabel(s, r)),
                  selected: _reason == r,
                  onSelected: (_) {
                    setState(() {
                      _reason = r;
                      _error = null;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: AkSpacing.md),
            AkTextField(
              label: s.reportDetailsLabel,
              controller: _detailsCtrl,
              hintText: s.reportDetailsHint,
              errorText: _error,
              maxLines: 3,
              maxLength: 500,
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
            ),
            const SizedBox(height: AkSpacing.md),
            AkButton(
              label: s.submit,
              icon: Icons.flag_outlined,
              variant: AkButtonVariant.destructive,
              onPressed: () => _submit(s),
            ),
          ],
        ),
      ),
    );
  }
}
