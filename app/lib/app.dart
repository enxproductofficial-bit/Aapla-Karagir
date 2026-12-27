import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/l10n/ak_customer_strings.dart';
import 'core/l10n/ak_localizations.dart';
import 'core/mock/ak_mock_data.dart';
import 'core/models/ak_models.dart';
import 'core/state/ak_app_state.dart';
import 'core/state/ak_worker_state.dart';
import 'core/theme/ak_colors.dart';
import 'core/theme/ak_theme.dart';
import 'features/auth/login_screen.dart';
import 'features/customer/categories_screen.dart';
import 'features/customer/customer_home_screen.dart';
import 'features/customer/customer_profile_screen.dart';
import 'features/customer/report_worker_sheet.dart';
import 'features/customer/search_results_screen.dart';
import 'features/customer/worker_profile_screen.dart';
import 'features/gallery/component_gallery_screen.dart';
import 'features/onboarding/language_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/onboarding/splash_screen.dart';
import 'features/worker/worker_dashboard_screen.dart';
import 'features/worker/worker_profile_manage_screen.dart';
import 'features/worker/worker_registration_screen.dart';

enum _AppStage { splash, onboarding, language, main }

class AaplaKaragirApp extends StatefulWidget {
  const AaplaKaragirApp({super.key});

  @override
  State<AaplaKaragirApp> createState() => _AaplaKaragirAppState();
}

class _AaplaKaragirAppState extends State<AaplaKaragirApp> {
  final AkAppState _state = AkAppState();
  final AkWorkerState _workerState = AkWorkerState();
  _AppStage _stage = _AppStage.splash;
  int _tabIndex = 0;

  @override
  void dispose() {
    _state.dispose();
    _workerState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _state,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: _state.locale,
          supportedLocales: AkLocalizations.supportedLocales,
          localizationsDelegates: const [
            AkLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: AkTheme.light(_state.locale),
          onGenerateTitle: (context) => AkLocalizations.of(context).appName,
          home: switch (_stage) {
            _AppStage.splash => SplashScreen(
                onFinished: () {
                  setState(() => _stage = _AppStage.onboarding);
                },
              ),
            _AppStage.onboarding => OnboardingScreen(
                onComplete: () {
                  _state.completeOnboarding();
                  setState(() => _stage = _AppStage.language);
                },
              ),
            _AppStage.language => LanguageScreen(
                initialLocale: _state.locale,
                onLocalePreview: _state.setLocale,
                onContinue: (locale) {
                  _state.completeLanguagePick(locale);
                  setState(() => _stage = _AppStage.main);
                },
              ),
            _AppStage.main => _CustomerShell(
                state: _state,
                workerState: _workerState,
                tabIndex: _tabIndex,
                onTabChanged: (index) => setState(() => _tabIndex = index),
              ),
          },
        );
      },
    );
  }
}

class _CustomerShell extends StatelessWidget {
  const _CustomerShell({
    required this.state,
    required this.workerState,
    required this.tabIndex,
    required this.onTabChanged,
  });

  final AkAppState state;
  final AkWorkerState workerState;
  final int tabIndex;
  final ValueChanged<int> onTabChanged;

  void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  /// SRS 12.5: Browsing requires no login. First Call, WhatsApp, Favourite,
  /// or Report prompts login and then resumes that action.
  void _requireLogin(
    BuildContext context, {
    AkPendingAction? pending,
    required VoidCallback onAllowed,
  }) {
    if (state.isLoggedIn) {
      onAllowed();
      return;
    }
    state.setPendingAction(pending);
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (loginCtx) => LoginScreen(
          showAuthReasonBanner: pending != null,
          onAuthenticated: (mobile, role, consentGiven) {
            state.signIn(
              mobile: mobile,
              role: role,
              consentGiven: consentGiven,
            );
            Navigator.of(loginCtx).pop();
            if (role == AkUserRole.worker) {
              _openWorkerDashboard(context);
              return;
            }
            final action = state.consumePendingAction();
            if (action != null) {
              final worker = findWorkerById(action.workerId);
              if (worker != null) {
                _executePendingAction(context, action.type, worker);
                return;
              }
            }
            onAllowed();
          },
        ),
      ),
    );
  }

  void _executePendingAction(
    BuildContext context,
    AkPendingActionType type,
    AkWorkerProfile worker,
  ) {
    final s = AkCustomerStrings.of(context);
    switch (type) {
      case AkPendingActionType.call:
        _snack(context, '${s.callingDialerMock} (${worker.maskedPhonePreview})');
      case AkPendingActionType.whatsapp:
        if (worker.whatsappInstalled) {
          _snack(context, s.whatsappOpeningMock);
        } else {
          _snack(context, s.whatsappMissingFallback);
        }
      case AkPendingActionType.favourite:
        state.toggleFavourite(worker.id);
      case AkPendingActionType.report:
        _openReportSheet(context, worker);
    }
  }

  Future<void> _openReportSheet(
    BuildContext context,
    AkWorkerProfile worker,
  ) async {
    final locale = Localizations.localeOf(context);
    final s = AkCustomerStrings.of(context);
    final result = await showAkReportWorkerSheet(
      context,
      workerName: worker.name.of(locale),
    );
    if (result != null && context.mounted) {
      final submitted = state.submitReport(
        workerId: worker.id,
        reason: result.$1,
        details: result.$2,
      );
      _snack(context, s.reportSubmitted(submitted.ticketNo));
    }
  }

  void _openSearch(
    BuildContext context, {
    String? categoryId,
    String? subcategoryId,
    String? query,
  }) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => AnimatedBuilder(
          animation: state,
          builder: (ctx, _) => SearchResultsScreen(
            state: state,
            initialCategoryId: categoryId,
            initialSubcategoryId: subcategoryId,
            initialQuery: query,
            onOpenWorker: (worker) => _openWorker(ctx, worker),
            onCallWorker: (worker) => _requireLogin(
              ctx,
              pending: AkPendingAction(
                type: AkPendingActionType.call,
                workerId: worker.id,
              ),
              onAllowed: () => _executePendingAction(
                ctx,
                AkPendingActionType.call,
                worker,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openWorker(BuildContext context, AkWorkerProfile worker) {
    state.markWorkerViewed(worker.id);
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => AnimatedBuilder(
          animation: state,
          builder: (ctx, _) {
            final s = AkCustomerStrings.of(ctx);
            return WorkerProfileScreen(
              state: state,
              worker: worker,
              onCall: () => _requireLogin(
                ctx,
                pending: AkPendingAction(
                  type: AkPendingActionType.call,
                  workerId: worker.id,
                ),
                onAllowed: () => _executePendingAction(
                  ctx,
                  AkPendingActionType.call,
                  worker,
                ),
              ),
              onWhatsApp: () => _requireLogin(
                ctx,
                pending: AkPendingAction(
                  type: AkPendingActionType.whatsapp,
                  workerId: worker.id,
                ),
                onAllowed: () => _executePendingAction(
                  ctx,
                  AkPendingActionType.whatsapp,
                  worker,
                ),
              ),
              onToggleFavourite: () => _requireLogin(
                ctx,
                pending: AkPendingAction(
                  type: AkPendingActionType.favourite,
                  workerId: worker.id,
                ),
                onAllowed: () => state.toggleFavourite(worker.id),
              ),
              onShare: () =>
                  _snack(ctx, '${s.shareCopiedMock}${worker.workerCode}'),
              onReport: () => _requireLogin(
                ctx,
                pending: AkPendingAction(
                  type: AkPendingActionType.report,
                  workerId: worker.id,
                ),
                onAllowed: () => _openReportSheet(ctx, worker),
              ),
            );
          },
        ),
      ),
    );
  }

  void _openLanguage(BuildContext context) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (langCtx) => LanguageScreen(
          initialLocale: state.locale,
          onLocalePreview: state.setLocale,
          onContinue: (locale) {
            state.setLocale(locale);
            Navigator.of(langCtx).pop();
          },
        ),
      ),
    );
  }

  void _openWorkerDashboard(BuildContext context) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (dashCtx) => WorkerDashboardScreen(
          workerState: workerState,
          onOpenRegistration: () => _openWorkerRegistration(dashCtx),
          onOpenProfileManage: () => _openWorkerProfileManage(dashCtx),
          onSwitchToCustomer: () => Navigator.of(dashCtx).pop(),
        ),
      ),
    );
  }

  void _openWorkerRegistration(BuildContext context) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (regCtx) => WorkerRegistrationScreen(
          workerState: workerState,
          onSubmitted: () => Navigator.of(regCtx).pop(),
        ),
      ),
    );
  }

  void _openWorkerProfileManage(BuildContext context) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (mgrCtx) => WorkerProfileManageScreen(
          workerState: workerState,
          onOpenWizard: () => _openWorkerRegistration(mgrCtx),
        ),
      ),
    );
  }

  void _openGallery(BuildContext context) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => AnimatedBuilder(
          animation: state,
          builder: (_, __) => ComponentGalleryScreen(
            currentLocale: state.locale,
            onLocaleChanged: state.setLocale,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AkCustomerStrings.of(context);

    final pages = <Widget>[
      CustomerHomeScreen(
        state: state,
        onOpenCategories: (catId) {
          if (catId == null) {
            onTabChanged(1);
          } else {
            Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (catCtx) => CategoriesScreen(
                  initialCategoryId: catId,
                  onSelectSubcategory: (cat, sub) => _openSearch(
                    catCtx,
                    categoryId: cat.id,
                    subcategoryId: sub.id,
                  ),
                ),
              ),
            );
          }
        },
        onOpenSearch: ({categoryId, subcategoryId, query}) => _openSearch(
          context,
          categoryId: categoryId,
          subcategoryId: subcategoryId,
          query: query,
        ),
        onOpenWorker: (worker) => _openWorker(context, worker),
        onCallWorker: (worker) => _requireLogin(
          context,
          pending: AkPendingAction(
            type: AkPendingActionType.call,
            workerId: worker.id,
          ),
          onAllowed: () => _executePendingAction(
            context,
            AkPendingActionType.call,
            worker,
          ),
        ),
      ),
      CategoriesScreen(
        onSelectSubcategory: (cat, sub) => _openSearch(
          context,
          categoryId: cat.id,
          subcategoryId: sub.id,
        ),
      ),
      CustomerProfileScreen(
        state: state,
        onRequestLogin: () => _requireLogin(context, onAllowed: () {}),
        onOpenLanguage: () => _openLanguage(context),
        onOpenGallery: () => _openGallery(context),
        onOpenWorker: (worker) => _openWorker(context, worker),
        onOpenWorkerMode: () => _openWorkerDashboard(context),
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: tabIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tabIndex,
        onDestinationSelected: onTabChanged,
        backgroundColor: AkColors.surface,
        indicatorColor: AkColors.primaryTint,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded, color: AkColors.primary),
            label: s.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.grid_view_outlined),
            selectedIcon:
                const Icon(Icons.grid_view_rounded, color: AkColors.primary),
            label: s.navCategories,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon:
                const Icon(Icons.person_rounded, color: AkColors.primary),
            label: s.navProfile,
          ),
        ],
      ),
    );
  }
}
