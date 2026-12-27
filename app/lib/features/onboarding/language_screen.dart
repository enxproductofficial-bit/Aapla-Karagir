import 'package:flutter/material.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';

/// Screen 3: Language choice — मराठी (default), हिन्दी, English as large cards.
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({
    super.key,
    required this.initialLocale,
    required this.onLocalePreview,
    required this.onContinue,
  });

  final Locale initialLocale;
  final ValueChanged<Locale> onLocalePreview;
  final ValueChanged<Locale> onContinue;

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  late Locale _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialLocale;
  }

  @override
  Widget build(BuildContext context) {
    final s = AkCustomerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;

    const options = <(Locale, String, String)>[
      (Locale('mr'), 'मराठी', 'महाराष्ट्रासाठी डीफॉल्ट भाषा'),
      (Locale('hi'), 'हिन्दी', 'हिंदी में ऐप का उपयोग करें'),
      (Locale('en'), 'English', 'Use the app in English'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(s.chooseLanguageTitle),
      ),
      body: ListView(
        padding: AkSpacing.screenPadding,
        children: [
          Text(
            s.chooseLanguageSubtitle,
            style: textTheme.bodyLarge?.copyWith(color: AkColors.textSecondary),
          ),
          const SizedBox(height: AkSpacing.lg),
          ...options.map((opt) {
            final isSelected = _selected.languageCode == opt.$1.languageCode;
            return Padding(
              padding: const EdgeInsets.only(bottom: AkSpacing.sm),
              child: Semantics(
                button: true,
                selected: isSelected,
                label: opt.$2,
                child: Material(
                  color: isSelected ? AkColors.primaryTint : AkColors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
                    side: BorderSide(
                      color: isSelected ? AkColors.primary : AkColors.border,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
                    onTap: () {
                      setState(() => _selected = opt.$1);
                      widget.onLocalePreview(opt.$1);
                    },
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 84),
                      child: Padding(
                        padding: const EdgeInsets.all(AkSpacing.md),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AkColors.primary
                                    : AkColors.accentTint,
                                borderRadius: BorderRadius.circular(
                                  AkSpacing.radiusSm,
                                ),
                              ),
                              child: Icon(
                                Icons.translate_rounded,
                                color: isSelected
                                    ? AkColors.textOnDark
                                    : AkColors.onAccent,
                              ),
                            ),
                            const SizedBox(width: AkSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(opt.$2, style: textTheme.headlineSmall),
                                  const SizedBox(height: 2),
                                  Text(opt.$3, style: textTheme.bodySmall),
                                ],
                              ),
                            ),
                            Icon(
                              isSelected
                                  ? Icons.radio_button_checked_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              color: isSelected
                                  ? AkColors.primary
                                  : AkColors.textSecondary,
                              size: 28,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
      bottomNavigationBar: AkStickyBottomAction(
        child: AkButton(
          label: s.continueBtn,
          icon: Icons.arrow_forward_rounded,
          onPressed: () => widget.onContinue(_selected),
        ),
      ),
    );
  }
}
