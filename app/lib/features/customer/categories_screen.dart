import 'package:flutter/material.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/mock/ak_mock_data.dart';
import '../../core/models/ak_models.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';

/// Screen 6: Categories and subcategories (all 6 categories & 35 subcategories
/// from SRS Section 12.2) with keyword search (e.g. "light wala").
class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({
    super.key,
    this.initialCategoryId,
    required this.onSelectSubcategory,
  });

  final String? initialCategoryId;
  final void Function(AkServiceCategory category, AkSubcategory subcategory)
      onSelectSubcategory;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  String? _selectedCategoryId;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.initialCategoryId;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final s = AkCustomerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;
    final q = _query.trim().toLowerCase();

    final matchingGroups = <(AkServiceCategory, List<AkSubcategory>)>[];
    for (final cat in kServiceCategories) {
      if (_selectedCategoryId != null && cat.id != _selectedCategoryId) {
        continue;
      }
      final subs = cat.subcategories.where((sub) {
        if (q.isEmpty) return true;
        if (sub.name.en.toLowerCase().contains(q) ||
            sub.name.mr.toLowerCase().contains(q) ||
            sub.name.hi.toLowerCase().contains(q) ||
            cat.name.en.toLowerCase().contains(q)) {
          return true;
        }
        return sub.keywords.any((k) => k.toLowerCase().contains(q));
      }).toList();
      if (subs.isNotEmpty) {
        matchingGroups.add((cat, subs));
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(s.allCategoriesTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AkSpacing.md,
          AkSpacing.sm,
          AkSpacing.md,
          AkSpacing.xl,
        ),
        children: [
          TextField(
            controller: _searchCtrl,
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: s.subcategorySearchHint,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      tooltip: s.close,
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchCtrl.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
            ),
          ),
          const SizedBox(height: AkSpacing.md),

          // Category selector chips (tapping over typing)
          Wrap(
            spacing: AkSpacing.xs,
            runSpacing: AkSpacing.xs,
            children: [
              ChoiceChip(
                label: Text(s.seeAllCategories),
                selected: _selectedCategoryId == null,
                onSelected: (_) => setState(() => _selectedCategoryId = null),
              ),
              ...kServiceCategories.map(
                (cat) => ChoiceChip(
                  label: Text(cat.name.of(locale)),
                  selected: _selectedCategoryId == cat.id,
                  onSelected: (_) => setState(() => _selectedCategoryId = cat.id),
                ),
              ),
            ],
          ),
          const SizedBox(height: AkSpacing.md),

          if (matchingGroups.isEmpty)
            AkEmptyState(
              title: s.noResultsTitle,
              subtitle: s.subcategorySearchHint,
            )
          else
            ...matchingGroups.map((group) {
              final cat = group.$1;
              final subs = group.$2;
              return Padding(
                padding: const EdgeInsets.only(bottom: AkSpacing.md),
                child: Card(
                  child: Padding(
                    padding: AkSpacing.cardPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AkColors.accentTint,
                                borderRadius:
                                    BorderRadius.circular(AkSpacing.radiusSm),
                              ),
                              child: Icon(
                                cat.icon,
                                color: AkColors.onAccent,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: AkSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cat.name.of(locale),
                                    style: textTheme.titleMedium,
                                  ),
                                  Text(
                                    s.subcategoriesCount(subs.length),
                                    style: textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AkSpacing.sm),
                        const Divider(),
                        ...subs.map(
                          (sub) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            minVerticalPadding: 12,
                            title: Text(
                              sub.name.of(locale),
                              style: textTheme.bodyLarge,
                            ),
                            trailing: const Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 16,
                              color: AkColors.primary,
                            ),
                            onTap: () => widget.onSelectSubcategory(cat, sub),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
