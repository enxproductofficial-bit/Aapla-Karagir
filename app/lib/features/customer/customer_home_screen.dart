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

/// Screen 5: Customer Home (location chip, search bar, category grid,
/// recent and favourite workers, offline cached-categories notice).
class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({
    super.key,
    required this.state,
    required this.onOpenCategories,
    required this.onOpenSearch,
    required this.onOpenWorker,
    required this.onCallWorker,
  });

  final AkAppState state;
  final void Function(String? categoryId) onOpenCategories;
  final void Function({String? categoryId, String? subcategoryId, String? query})
      onOpenSearch;
  final ValueChanged<AkWorkerProfile> onOpenWorker;
  final ValueChanged<AkWorkerProfile> onCallWorker;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final l10n = AkLocalizations.of(context);
    final s = AkCustomerStrings.of(context);
    final textTheme = Theme.of(context).textTheme;

    final recentWorkers = state.recentWorkerIds
        .map(findWorkerById)
        .whereType<AkWorkerProfile>()
        .toList();
    final favouriteWorkers = state.favouriteIds
        .map(findWorkerById)
        .whereType<AkWorkerProfile>()
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AkColors.accent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.handyman_rounded,
                size: 20,
                color: AkColors.onAccent,
              ),
            ),
            const SizedBox(width: AkSpacing.xs),
            Flexible(child: Text(l10n.appName, overflow: TextOverflow.ellipsis)),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () => state.toggleOffline(!state.isOffline),
            icon: Icon(
              state.isOffline ? Icons.wifi_off_rounded : Icons.wifi_rounded,
              size: 18,
            ),
            label: Text(state.isOffline ? l10n.stateOffline : s.statusLive),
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
          if (state.isOffline) ...[
            AkOfflineBanner(
              onRetry: () => state.toggleOffline(false),
            ),
            const SizedBox(height: AkSpacing.sm),
          ],

          // Location chip
          AkLocationChip(
            locationLabel: state.selectedVillage.displayLabel(locale),
            onTap: () async {
              final picked = await showAkLocationPicker(
                context,
                currentVillage: state.selectedVillage,
              );
              if (picked != null) state.selectVillage(picked);
            },
          ),
          const SizedBox(height: AkSpacing.md),

          // Greeting & Search bar
          Text(s.homeGreeting, style: textTheme.headlineSmall),
          const SizedBox(height: AkSpacing.xs),
          TextField(
            textInputAction: TextInputAction.search,
            onSubmitted: (q) => onOpenSearch(query: q.trim()),
            decoration: InputDecoration(
              hintText: s.searchHint,
              prefixIcon: const Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: AkSpacing.lg),

          // Category Grid (min 96dp tiles)
          Row(
            children: [
              Expanded(
                child: Text(s.categoriesTitle, style: textTheme.titleLarge),
              ),
              TextButton.icon(
                onPressed: () => onOpenCategories(null),
                icon: const Icon(Icons.grid_view_rounded, size: 18),
                label: Text(s.seeAllCategories),
              ),
            ],
          ),
          const SizedBox(height: AkSpacing.xs),
          LayoutBuilder(
            builder: (context, constraints) {
              final textScale = MediaQuery.textScalerOf(context).scale(1);
              final cols = constraints.maxWidth < 340 || textScale >= 1.5 ? 2 : 3;
              const spacing = AkSpacing.xs;
              final tileWidth =
                  (constraints.maxWidth - (spacing * (cols - 1))) / cols;
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: kServiceCategories.map((cat) {
                  return SizedBox(
                    width: tileWidth,
                    child: AkCategoryTile(
                      icon: cat.icon,
                      label: cat.name.of(locale),
                      onTap: () => onOpenCategories(cat.id),
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: AkSpacing.lg),

          // Recent workers
          if (recentWorkers.isNotEmpty) ...[
            Text(s.recentWorkersTitle, style: textTheme.titleLarge),
            const SizedBox(height: AkSpacing.xs),
            ...recentWorkers.map(
              (worker) => Padding(
                padding: const EdgeInsets.only(bottom: AkSpacing.sm),
                child: AkWorkerCard(
                  worker: worker.toCard(locale),
                  onViewProfile: () => onOpenWorker(worker),
                  onCall: worker.callConsented ? () => onCallWorker(worker) : null,
                ),
              ),
            ),
            const SizedBox(height: AkSpacing.md),
          ],

          // Favourite workers
          Text(s.favouriteWorkersTitle, style: textTheme.titleLarge),
          const SizedBox(height: AkSpacing.xs),
          if (favouriteWorkers.isEmpty)
            AkEmptyState(
              icon: Icons.favorite_border_rounded,
              title: s.favouriteWorkersTitle,
              subtitle: s.noFavouritesYet,
            )
          else
            ...favouriteWorkers.map(
              (worker) => Padding(
                padding: const EdgeInsets.only(bottom: AkSpacing.sm),
                child: AkWorkerCard(
                  worker: worker.toCard(locale),
                  onViewProfile: () => onOpenWorker(worker),
                  onCall: worker.callConsented ? () => onCallWorker(worker) : null,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
