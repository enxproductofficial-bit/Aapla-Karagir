import 'package:flutter/material.dart';
import '../mock/ak_mock_data.dart';
import '../models/ak_models.dart';

/// Lightweight ChangeNotifier state for Phase 1 UI prototype
/// (good for 2 GB RAM devices; zero external state-management overhead).
class AkAppState extends ChangeNotifier {
  Locale _locale = const Locale('mr');
  bool _hasSeenOnboarding = false;
  bool _hasPickedLanguage = false;
  bool _isLoggedIn = false;
  String? _mobile;
  String _customerName = 'Sunita Jadhav';
  AkUserRole _role = AkUserRole.customer;
  AkVillage _selectedVillage = kMockVillages.first; // Waluj (431136)
  bool _isOffline = false;
  bool _simulateError = false;
  bool _consentGranted = false;
  DateTime? _consentGrantedAt;
  final Set<String> _favouriteIds = <String>{'w-001'};
  final List<String> _recentWorkerIds = <String>['w-001', 'w-003'];
  final List<AkSubmittedReport> _reports = <AkSubmittedReport>[];
  AkPendingAction? _pendingAction;

  Locale get locale => _locale;
  bool get hasSeenOnboarding => _hasSeenOnboarding;
  bool get hasPickedLanguage => _hasPickedLanguage;
  bool get isLoggedIn => _isLoggedIn;
  String? get mobile => _mobile;
  String get customerName => _customerName;
  AkUserRole get role => _role;
  AkVillage get selectedVillage => _selectedVillage;
  bool get isOffline => _isOffline;
  bool get simulateError => _simulateError;
  bool get consentGranted => _consentGranted;
  DateTime? get consentGrantedAt => _consentGrantedAt;
  List<String> get favouriteIds => List.unmodifiable(_favouriteIds);
  List<String> get recentWorkerIds => List.unmodifiable(_recentWorkerIds);
  List<AkSubmittedReport> get reports => List.unmodifiable(_reports);
  AkPendingAction? get pendingAction => _pendingAction;

  bool isFavourite(String workerId) => _favouriteIds.contains(workerId);

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
  }

  void completeOnboarding() {
    _hasSeenOnboarding = true;
    notifyListeners();
  }

  void completeLanguagePick(Locale locale) {
    _locale = locale;
    _hasPickedLanguage = true;
    notifyListeners();
  }

  void selectVillage(AkVillage village) {
    _selectedVillage = village;
    notifyListeners();
  }

  void toggleOffline(bool value) {
    _isOffline = value;
    notifyListeners();
  }

  void toggleSimulateError(bool value) {
    _simulateError = value;
    notifyListeners();
  }

  void setPendingAction(AkPendingAction? action) {
    _pendingAction = action;
    notifyListeners();
  }

  AkPendingAction? consumePendingAction() {
    final action = _pendingAction;
    _pendingAction = null;
    return action;
  }

  void signIn({
    required String mobile,
    required AkUserRole role,
    required bool consentGiven,
  }) {
    _isLoggedIn = true;
    _mobile = mobile;
    _role = role;
    _consentGranted = consentGiven;
    _consentGrantedAt = DateTime.now();
    notifyListeners();
  }

  void updateCustomerName(String name) {
    _customerName = name.trim();
    notifyListeners();
  }

  void markWorkerViewed(String workerId) {
    _recentWorkerIds.remove(workerId);
    _recentWorkerIds.insert(0, workerId);
    if (_recentWorkerIds.length > 6) {
      _recentWorkerIds.removeLast();
    }
    notifyListeners();
  }

  void toggleFavourite(String workerId) {
    if (_favouriteIds.contains(workerId)) {
      _favouriteIds.remove(workerId);
    } else if (_favouriteIds.length < 100) {
      _favouriteIds.add(workerId);
    }
    notifyListeners();
  }

  AkSubmittedReport submitReport({
    required String workerId,
    required AkReportReason reason,
    required String details,
  }) {
    final number = 78 + _reports.length;
    final report = AkSubmittedReport(
      ticketNo: 'CMP-2027-000$number',
      workerId: workerId,
      reason: reason,
      details: details.trim(),
      createdAt: DateTime.now(),
    );
    _reports.add(report);
    notifyListeners();
    return report;
  }

  void withdrawConsentAndLogout() {
    _consentGranted = false;
    _consentGrantedAt = null;
    logout();
  }

  void deleteAccount() {
    _favouriteIds.clear();
    _recentWorkerIds.clear();
    _consentGranted = false;
    _consentGrantedAt = null;
    logout();
  }

  void logout() {
    _isLoggedIn = false;
    _mobile = null;
    _pendingAction = null;
    notifyListeners();
  }
}
