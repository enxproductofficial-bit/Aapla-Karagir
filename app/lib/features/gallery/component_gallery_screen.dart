import 'package:flutter/material.dart';
import '../../core/l10n/ak_localizations.dart';
import '../../core/mock/ak_mock_samples.dart';
import '../../core/models/ak_models.dart';
import '../../core/theme/ak_colors.dart';
import '../../core/theme/ak_spacing.dart';
import '../../widgets/ak_widgets.dart';

enum _GalleryListState { skeleton, empty, error, offline }

/// Stage 1 Component Gallery screen demonstrating every design token,
/// reusable component, state view, Marathi/Hindi/English localisation,
/// and live 320dp / 200% text scale verification toggles.
class ComponentGalleryScreen extends StatefulWidget {
  const ComponentGalleryScreen({
    super.key,
    required this.currentLocale,
    required this.onLocaleChanged,
  });

  final Locale currentLocale;
  final ValueChanged<Locale> onLocaleChanged;

  @override
  State<ComponentGalleryScreen> createState() => _ComponentGalleryScreenState();
}

class _ComponentGalleryScreenState extends State<ComponentGalleryScreen> {
  final TextEditingController _mobileController = TextEditingController();
  bool _scale200 = false;
  bool _narrow320 = false;
  String? _selectedCategoryId = 'electrical';
  int _currentStep = 3;
  _GalleryListState _listState = _GalleryListState.skeleton;
  bool _showMobileError = false;
  bool _showOtpError = true;

  @override
  void dispose() {
    _mobileController.dispose();
    super.dispose();
  }

  void _showNotice(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AkLocalizations.of(context);
    final baseMedia = MediaQuery.of(context);
    final effectiveMedia = baseMedia.copyWith(
      textScaler: _scale200
          ? const TextScaler.linear(2.0)
          : baseMedia.textScaler,
    );

    final sampleWorker = AkWorkerCardData(
      id: 'w-001',
      workerCode: 'AK-MH-000123',
      name: l10n.sampleWorkerName,
      primaryService: l10n.sampleWorkerService,
      villageLabel: l10n.sampleWorkerVillage,
      distanceKm: 3.0,
      availability: AkAvailability.available,
      verificationLevel: AkVerificationLevel.idChecked,
      experienceYears: 8,
      visitingCharge: 100,
      photoInitials: l10n.sampleWorkerName.isNotEmpty
          ? l10n.sampleWorkerName.characters.first
          : 'R',
      callConsented: true,
      whatsappConsented: true,
    );

    Widget bodyContent = ListView(
      padding: const EdgeInsets.fromLTRB(
        AkSpacing.md,
        AkSpacing.md,
        AkSpacing.md,
        AkSpacing.xl,
      ),
      children: [
        _buildTopControls(context, l10n),
        const SizedBox(height: AkSpacing.lg),

        // 1. Color Tokens
        _SectionHeader(title: l10n.sectionColors),
        const SizedBox(height: AkSpacing.xs),
        _buildColorSwatches(l10n),
        const SizedBox(height: AkSpacing.lg),

        // 2. Typography
        _SectionHeader(title: l10n.sectionTypography),
        const SizedBox(height: AkSpacing.xs),
        _buildTypographyCard(context, l10n),
        const SizedBox(height: AkSpacing.lg),

        // 3. Buttons
        _SectionHeader(title: l10n.sectionButtons),
        const SizedBox(height: AkSpacing.xs),
        AkButton(
          label: l10n.primaryAction,
          icon: Icons.arrow_forward_rounded,
          onPressed: () => _showNotice(l10n.primaryAction),
        ),
        const SizedBox(height: AkSpacing.xs),
        AkButton(
          label: l10n.accentAction,
          icon: Icons.call_rounded,
          variant: AkButtonVariant.accent,
          onPressed: () => _showNotice(l10n.accentAction),
        ),
        const SizedBox(height: AkSpacing.xs),
        AkButton(
          label: l10n.secondaryAction,
          icon: Icons.location_on_outlined,
          variant: AkButtonVariant.secondary,
          onPressed: () => _showNotice(l10n.secondaryAction),
        ),
        const SizedBox(height: AkSpacing.xs),
        AkButton(
          label: l10n.destructiveAction,
          icon: Icons.delete_outline_rounded,
          variant: AkButtonVariant.destructive,
          onPressed: () => _showNotice(l10n.destructiveAction),
        ),
        const SizedBox(height: AkSpacing.xs),
        Wrap(
          spacing: AkSpacing.xs,
          runSpacing: AkSpacing.xs,
          children: [
            AkButton(
              label: l10n.loadingAction,
              isLoading: true,
              expand: false,
              onPressed: () {},
            ),
            AkButton(
              label: l10n.disabledAction,
              expand: false,
              onPressed: null,
            ),
          ],
        ),
        const SizedBox(height: AkSpacing.lg),

        // 4. Text field & OTP Boxes
        _SectionHeader(title: l10n.sectionInputs),
        const SizedBox(height: AkSpacing.xs),
        AkTextField(
          label: l10n.mobileLabel,
          controller: _mobileController,
          hintText: l10n.mobileHint,
          helperText: l10n.mobileHelper,
          errorText: _showMobileError ? l10n.mobileError : null,
          prefixIcon: Icons.phone_android_rounded,
          prefixText: '+91 ',
          keyboardType: TextInputType.phone,
          maxLength: 10,
          onChanged: (value) {
            final valid = RegExp(r'^[6-9]\d{9}$').hasMatch(value);
            setState(() => _showMobileError = value.isNotEmpty && !valid);
          },
        ),
        const SizedBox(height: AkSpacing.md),
        AkOtpInput(
          label: l10n.otpLabel,
          errorText: _showOtpError ? l10n.otpErrorAttempts(3) : null,
          helperText: l10n.otpResendIn(24),
          onChanged: (code) {
            if (code.length == 6 && _showOtpError) {
              setState(() => _showOtpError = false);
            }
          },
        ),
        const SizedBox(height: AkSpacing.lg),

        // 5. Category Tiles
        _SectionHeader(title: l10n.sectionCategories),
        const SizedBox(height: AkSpacing.xs),
        LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth < 340 || _scale200
                ? 2
                : 3;
            const spacing = AkSpacing.xs;
            final tileWidth =
                (constraints.maxWidth - (spacing * (crossAxisCount - 1))) /
                    crossAxisCount;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: kSampleCategories.map((cat) {
                return SizedBox(
                  width: tileWidth,
                  child: AkCategoryTile(
                    icon: cat.icon,
                    label: l10n.byKey(cat.labelKey),
                    isSelected: _selectedCategoryId == cat.id,
                    onTap: () => setState(() => _selectedCategoryId = cat.id),
                  ),
                );
              }).toList(),
            );
          },
        ),
        const SizedBox(height: AkSpacing.lg),

        // 6. Worker Card, Location Chip & Badges
        _SectionHeader(title: l10n.sectionWorkerCard),
        const SizedBox(height: AkSpacing.xs),
        AkLocationChip(
          locationLabel: l10n.sampleLocationLabel,
          onTap: () => _showNotice(l10n.secondaryAction),
        ),
        const SizedBox(height: AkSpacing.sm),
        AkWorkerCard(
          worker: sampleWorker,
          onViewProfile: () => _showNotice(l10n.viewProfile),
          onCall: () => _showNotice(l10n.callButton),
        ),
        const SizedBox(height: AkSpacing.sm),
        Card(
          child: Padding(
            padding: AkSpacing.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AkSpacing.xs,
                  runSpacing: AkSpacing.xs,
                  children: const [
                    AkAvailabilityChip(availability: AkAvailability.available),
                    AkAvailabilityChip(
                      availability: AkAvailability.notAvailable,
                    ),
                  ],
                ),
                const SizedBox(height: AkSpacing.sm),
                Wrap(
                  spacing: AkSpacing.xs,
                  runSpacing: AkSpacing.xs,
                  children: const [
                    AkVerificationBadge(level: AkVerificationLevel.none),
                    AkVerificationBadge(
                      level: AkVerificationLevel.phoneVerified,
                    ),
                    AkVerificationBadge(
                      level: AkVerificationLevel.idChecked,
                      showDisclaimer: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AkSpacing.lg),

        // 7. Worker Profile Lifecycle States (SRS 12.4)
        _SectionHeader(title: l10n.sectionStatusChips),
        const SizedBox(height: AkSpacing.xs),
        Card(
          child: Padding(
            padding: AkSpacing.cardPadding,
            child: Wrap(
              spacing: AkSpacing.xs,
              runSpacing: AkSpacing.xs,
              children: AkProfileStatus.values
                  .map((s) => AkStatusBadge(status: s))
                  .toList(),
            ),
          ),
        ),
        const SizedBox(height: AkSpacing.lg),

        // 8. Step Progress Bar
        _SectionHeader(title: l10n.sectionStepBar),
        const SizedBox(height: AkSpacing.xs),
        Card(
          child: Padding(
            padding: AkSpacing.cardPadding,
            child: Column(
              children: [
                AkStepProgressBar(
                  currentStep: _currentStep,
                  totalSteps: 7,
                  isDraftSaved: true,
                ),
                const SizedBox(height: AkSpacing.sm),
                Wrap(
                  spacing: AkSpacing.xs,
                  runSpacing: AkSpacing.xs,
                  children: [
                    AkButton(
                      label: '−',
                      expand: false,
                      variant: AkButtonVariant.secondary,
                      onPressed: _currentStep > 1
                          ? () => setState(() => _currentStep--)
                          : null,
                    ),
                    AkButton(
                      label: '+',
                      expand: false,
                      variant: AkButtonVariant.secondary,
                      onPressed: _currentStep < 7
                          ? () => setState(() => _currentStep++)
                          : null,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AkSpacing.lg),

        // 9. Permission Primers
        _SectionHeader(title: l10n.sectionPermissionPrimer),
        const SizedBox(height: AkSpacing.xs),
        AkPermissionPrimerCard(
          icon: Icons.location_on_rounded,
          title: l10n.locationPrimerTitle,
          body: l10n.locationPrimerBody,
          allowLabel: l10n.locationPrimerAllow,
          onAllow: () => _showNotice(l10n.locationPrimerAllow),
          onDismiss: () => _showNotice(l10n.notNow),
        ),
        const SizedBox(height: AkSpacing.sm),
        AkPermissionPrimerCard(
          icon: Icons.photo_camera_rounded,
          title: l10n.cameraPrimerTitle,
          body: l10n.cameraPrimerBody,
          allowLabel: l10n.cameraPrimerAllow,
          onAllow: () => _showNotice(l10n.cameraPrimerAllow),
          onDismiss: () => _showNotice(l10n.notNow),
        ),
        const SizedBox(height: AkSpacing.lg),

        // 10. List States
        _SectionHeader(title: l10n.sectionStates),
        const SizedBox(height: AkSpacing.xs),
        Wrap(
          spacing: AkSpacing.xs,
          runSpacing: AkSpacing.xs,
          children: _GalleryListState.values.map((st) {
            final label = switch (st) {
              _GalleryListState.skeleton => l10n.stateSkeleton,
              _GalleryListState.empty => l10n.stateEmpty,
              _GalleryListState.error => l10n.stateError,
              _GalleryListState.offline => l10n.stateOffline,
            };
            return ChoiceChip(
              label: Text(label),
              selected: _listState == st,
              onSelected: (_) => setState(() => _listState = st),
            );
          }).toList(),
        ),
        const SizedBox(height: AkSpacing.sm),
        _buildSelectedListState(l10n),
      ],
    );

    if (_narrow320) {
      bodyContent = ColoredBox(
        color: AkColors.surfaceMuted,
        child: Center(
          child: Container(
            width: 320,
            decoration: BoxDecoration(
              color: AkColors.background,
              border: Border.symmetric(
                vertical: BorderSide(color: AkColors.primary, width: 2),
              ),
            ),
            child: bodyContent,
          ),
        ),
      );
    }

    return MediaQuery(
      data: effectiveMedia,
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.appName),
              Text(
                l10n.galleryTitle,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        body: bodyContent,
        bottomNavigationBar: AkStickyBottomAction(
          caption: l10n.mainActionHint,
          child: AkButton(
            label: l10n.primaryAction,
            icon: Icons.arrow_forward_rounded,
            onPressed: () => _showNotice(l10n.primaryAction),
          ),
        ),
      ),
    );
  }

  Widget _buildTopControls(BuildContext context, AkLocalizations l10n) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: AkSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.gallerySubtitle, style: textTheme.bodyMedium),
            const SizedBox(height: AkSpacing.sm),
            Text(l10n.languageLabel, style: textTheme.titleSmall),
            const SizedBox(height: AkSpacing.xs),
            Wrap(
              spacing: AkSpacing.xs,
              runSpacing: AkSpacing.xs,
              children: [
                ChoiceChip(
                  label: Text(l10n.langMr),
                  selected: widget.currentLocale.languageCode == 'mr',
                  onSelected: (_) => widget.onLocaleChanged(const Locale('mr')),
                ),
                ChoiceChip(
                  label: Text(l10n.langHi),
                  selected: widget.currentLocale.languageCode == 'hi',
                  onSelected: (_) => widget.onLocaleChanged(const Locale('hi')),
                ),
                ChoiceChip(
                  label: Text(l10n.langEn),
                  selected: widget.currentLocale.languageCode == 'en',
                  onSelected: (_) => widget.onLocaleChanged(const Locale('en')),
                ),
              ],
            ),
            const SizedBox(height: AkSpacing.sm),
            const Divider(),
            const SizedBox(height: AkSpacing.xs),
            Text(l10n.accessibilityPreview, style: textTheme.titleSmall),
            const SizedBox(height: AkSpacing.xs),
            Wrap(
              spacing: AkSpacing.xs,
              runSpacing: AkSpacing.xs,
              children: [
                FilterChip(
                  label: Text(l10n.scale200Toggle),
                  selected: _scale200,
                  onSelected: (v) => setState(() => _scale200 = v),
                ),
                FilterChip(
                  label: Text(l10n.width320Toggle),
                  selected: _narrow320,
                  onSelected: (v) => setState(() => _narrow320 = v),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorSwatches(AkLocalizations l10n) {
    final swatches = <(String, String, Color, Color)>[
      (l10n.colorPrimary, '#1B4F8A', AkColors.primary, AkColors.textOnDark),
      (l10n.colorAccent, '#E8871E', AkColors.accent, AkColors.onAccent),
      (l10n.colorSuccess, '#1E7D4F', AkColors.success, AkColors.textOnDark),
      (l10n.colorError, '#B3261E', AkColors.error, AkColors.textOnDark),
      (l10n.colorWarning, '#FFF3E0', AkColors.warningTint, AkColors.warning),
      (l10n.colorBackground, '#FAF8F5', AkColors.background, AkColors.textPrimary),
      (l10n.colorSurface, '#FFFFFF', AkColors.surface, AkColors.textPrimary),
    ];

    return Wrap(
      spacing: AkSpacing.xs,
      runSpacing: AkSpacing.xs,
      children: swatches.map((item) {
        return Container(
          constraints: const BoxConstraints(minWidth: 130),
          padding: const EdgeInsets.all(AkSpacing.sm),
          decoration: BoxDecoration(
            color: item.$3,
            borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
            border: Border.all(color: AkColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.$1,
                style: TextStyle(
                  color: item.$4,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(
                item.$2,
                style: TextStyle(color: item.$4, fontSize: 13),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTypographyCard(BuildContext context, AkLocalizations l10n) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: AkSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.appName, style: textTheme.headlineMedium),
            const SizedBox(height: AkSpacing.xxs),
            Text(l10n.sampleWorkerName, style: textTheme.titleMedium),
            const SizedBox(height: AkSpacing.xs),
            Text(l10n.bodySampleText, style: textTheme.bodyMedium),
            const SizedBox(height: AkSpacing.xs),
            Text(l10n.badgeDisclaimer, style: textTheme.bodySmall),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedListState(AkLocalizations l10n) {
    switch (_listState) {
      case _GalleryListState.skeleton:
        return const AkSkeletonList(itemCount: 2);
      case _GalleryListState.empty:
        return AkEmptyState(
          title: l10n.emptyTitle,
          subtitle: l10n.emptySubtitle,
          actionLabel: l10n.emptyCta,
          onAction: () => _showNotice(l10n.emptyCta),
        );
      case _GalleryListState.error:
        return AkErrorState(
          title: l10n.errorTitle,
          subtitle: l10n.errorSubtitle,
          onRetry: () => setState(() => _listState = _GalleryListState.skeleton),
        );
      case _GalleryListState.offline:
        return AkOfflineBanner(
          onRetry: () => setState(() => _listState = _GalleryListState.skeleton),
        );
    }
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AkColors.primaryDark,
          ),
    );
  }
}
