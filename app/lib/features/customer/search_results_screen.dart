import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/l10n/ak_customer_strings.dart';
import '../../core/l10n/ak_localizations.dart';
import '../../core/mock/ak_mock_data.dart';
import '../../core/models/ak_models.dart';
import '../../core/state/ak_app_state.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';
import '../location/location_picker_sheet.dart';

/// Screen 7: Search results (FR-032, FR-033, FR-034, SRS 12.3).
/// Orders by distance band → availability → verification level → distance.
/// Widens 5 → 10 → 25 km automatically if fewer than 3 results and tells the user.
class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({
    super.key,
    required this.state,
    this.initialCategoryId,
    this.initialSubcategoryId,
    this.initialQuery,
    required this.onOpenWorker,
    required this.onCallWorker,
  });

  final AkAppState state;
  final String? initialCategoryId;
  final String? initialSubcategoryId;
  final String? initialQuery;
  final ValueChanged<AkWorkerProfile> onOpenWorker;
  final ValueChanged<AkWorkerProfile> onCallWorker;

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  late final TextEditingController _queryCtrl;
  int _selectedRadiusKm = 5;
  bool _availableOnly = false;
  bool _isLoading = true;
  bool _hasError = false;
  Timer? _loadTimer;

  @override
  void initState() {
    super.initState();
    _queryCtrl = TextEditingController(text: widget.initialQuery ?? '');
    _simulateLoad();
  }

  @override
  void dispose() {
    _loadTimer?.cancel();
    _queryCtrl.dispose();
    super.dispose();
  }

  void _simulateLoad() {
    _loadTimer?.cancel();
    setState(() {
      _isLoading = true;
      _hasError = widget.state.simulateError;
    });
    _loadTimer = Timer(const Duration(milliseconds: 450), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  int _distanceBand(double km) {
    if (km <= 2) return 1;
    if (km <= 5) return 2;
    if (km <= 10) return 3;
    return 4;
  }

  int _verificationRank(AkVerificationLevel level) => switch (level) {
        AkVerificationLevel.idChecked => 2,
        AkVerificationLevel.phoneVerified => 1,
        AkVerificationLevel.none => 0,
      };

  List<AkWorkerProfile> _filterWorkers(int radiusKm) {
    final q = _queryCtrl.text.trim().toLowerCase();
    final filtered = kMockWorkers.where((w) {
      if (widget.initialCategoryId != null &&
          w.categoryId != widget.initialCategoryId) {
        return false;
      }
      if (widget.initialSubcategoryId != null &&
          !w.subcategoryIds.contains(widget.initialSubcategoryId)) {
        return false;
      }
      if (_availableOnly && w.availability != AkAvailability.available) {
        return false;
      }
      if (w.distanceKm > radiusKm) return false;
      if (q.isNotEmpty) {
        final haystack = [
          w.name.en,
          w.name.mr,
          w.name.hi,
          w.primaryService.en,
          w.primaryService.mr,
          w.primaryService.hi,
          w.villageLabel.en,
          w.villageLabel.mr,
          w.villageLabel.hi,
          ...w.subcategoryIds,
        ].join(' ').toLowerCase();
        if (!haystack.contains(q)) return false;
      }
      return true;
    }).toList();

    filtered.sort((a, b) {
      final bandCmp = _distanceBand(a.distanceKm).compareTo(_distanceBand(b.distanceKm));
      if (bandCmp != 0) return bandCmp;
      final availCmp = a.availability.index.compareTo(b.availability.index);
      if (availCmp != 0) return availCmp;
      final verCmp = _verificationRank(b.verificationLevel)
          .compareTo(_verificationRank(a.verificationLevel));
      if (verCmp != 0) return verCmp;
      return a.distanceKm.compareTo(b.distanceKm);
    });
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final l10n = AkLocalizations.of(context);
    final s = AkCustomerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;

    // Auto-widen radius: 5 → 10 → 25 km if < 3 results (SRS 12.3).
    var effectiveRadius = _selectedRadiusKm;
    var widened = false;
    var results = _filterWorkers(effectiveRadius);
    if (results.length < 3 && effectiveRadius < 25) {
      for (final nextRadius in const [10, 25]) {
        if (nextRadius <= effectiveRadius) continue;
        effectiveRadius = nextRadius;
        widened = true;
        results = _filterWorkers(effectiveRadius);
        if (results.length >= 3) break;
      }
    }

    final titleSub = findSubcategoryById(widget.initialSubcategoryId);
    final titleCat = findCategoryById(widget.initialCategoryId);
    final heading = titleSub?.name.of(locale) ??
        titleCat?.name.of(locale) ??
        s.resultsTitle;

    return Scaffold(
      appBar: AppBar(
        title: Text(heading),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AkSpacing.md,
          AkSpacing.sm,
          AkSpacing.md,
          AkSpacing.xl,
        ),
        children: [
          if (widget.state.isOffline) ...[
            AkOfflineBanner(
              onRetry: () {
                widget.state.toggleOffline(false);
                _simulateLoad();
              },
            ),
            const SizedBox(height: AkSpacing.sm),
          ],

          AkLocationChip(
            locationLabel: widget.state.selectedVillage.displayLabel(locale),
            onTap: () async {
              final picked = await showAkLocationPicker(
                context,
                currentVillage: widget.state.selectedVillage,
              );
              if (picked != null) {
                widget.state.selectVillage(picked);
                _simulateLoad();
              }
            },
          ),
          const SizedBox(height: AkSpacing.sm),

          // Search box
          TextField(
            controller: _queryCtrl,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _simulateLoad(),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: s.searchHint,
              prefixIcon: const Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: AkSpacing.sm),

          // Radius & Availability filters (strictly MVP — no rating/price/schedule)
          Text(s.filterRadiusLabel, style: textTheme.labelMedium),
          const SizedBox(height: AkSpacing.xxs),
          Wrap(
            spacing: AkSpacing.xs,
            runSpacing: AkSpacing.xs,
            children: [
              for (final km in const [5, 10, 25, 50])
                ChoiceChip(
                  label: Text(s.radiusKm(km)),
                  selected: _selectedRadiusKm == km,
                  onSelected: (_) {
                    setState(() => _selectedRadiusKm = km);
                    _simulateLoad();
                  },
                ),
              FilterChip(
                label: Text(s.filterAvailableOnly),
                selected: _availableOnly,
                onSelected: (v) {
                  setState(() => _availableOnly = v);
                  _simulateLoad();
                },
              ),
              FilterChip(
                label: Text(s.simulateError),
                selected: _hasError,
                onSelected: (v) => setState(() => _hasError = v),
              ),
            ],
          ),
          const SizedBox(height: AkSpacing.md),

          if (_isLoading)
            const AkSkeletonList(itemCount: 3)
          else if (_hasError)
            AkErrorState(
              title: l10n.errorTitle,
              subtitle: l10n.errorSubtitle,
              onRetry: () {
                widget.state.toggleSimulateError(false);
                setState(() => _hasError = false);
                _simulateLoad();
              },
            )
          else ...[
            if (widened && results.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(AkSpacing.sm),
                decoration: BoxDecoration(
                  color: AkColors.warningTint,
                  borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
                  border: Border.all(
                    color: AkColors.accent.withValues(alpha: 0.55),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.radar_rounded, color: AkColors.warning),
                    const SizedBox(width: AkSpacing.xs),
                    Expanded(
                      child: Text(
                        s.areaWidenedNotice(effectiveRadius),
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AkSpacing.sm),
            ],
            if (results.isEmpty)
              AkEmptyState(
                title: s.noResultsTitle,
                subtitle: s.noResultsSub,
                actionLabel: _selectedRadiusKm < 25 ? s.widenTo25Km : null,
                onAction: _selectedRadiusKm < 25
                    ? () {
                        setState(() {
                          _selectedRadiusKm = 25;
                          _availableOnly = false;
                        });
                      }
                    : null,
              )
            else ...[
              Text(
                s.resultsCount(results.length),
                style: textTheme.titleSmall?.copyWith(
                  color: AkColors.textSecondary,
                ),
              ),
              const SizedBox(height: AkSpacing.xs),
              ...results.map(
                (w) => Padding(
                  padding: const EdgeInsets.only(bottom: AkSpacing.sm),
                  child: AkWorkerCard(
                    worker: w.toCard(locale),
                    onViewProfile: () => widget.onOpenWorker(w),
                    onCall: w.callConsented ? () => widget.onCallWorker(w) : null,
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
