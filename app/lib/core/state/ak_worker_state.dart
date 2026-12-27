import 'package:flutter/material.dart';
import '../models/ak_models.dart';

/// Holds Worker Registration 7-step draft, Dashboard state, all 7 lifecycle
/// states (SRS 12.4), and Profile Management pending-approval edits (FR-017).
class AkWorkerState extends ChangeNotifier {
  // Draft progress (saved automatically on each step change).
  int _draftStep = 1;
  bool _hasStartedDraft = true;
  bool _otpVerified = false;
  String _mobile = '';

  // Step 2: Name, Photo, optional Gender & DOB
  String _fullName = 'Ramesh Pawar';
  String _photoLabel = 'ramesh_profile.jpg (320 KB)';
  bool _hasPhoto = true;
  String _gender = 'prefer_not_to_say';
  DateTime? _dob;

  // Step 3: Services & Experience
  final Set<String> _selectedCategoryIds = <String>{'electrical'};
  final Set<String> _selectedSubcategoryIds = <String>{
    'electrician',
    'fan_repair',
    'home_wiring',
  };
  String _primarySubcategoryId = 'electrician';
  int _experienceYears = 8;

  // Step 4: Base location & service areas
  String _baseVillageId = 'v-waluj';
  String _pincode = '431136';
  String _privateAddress = 'Plot 14, Near Hanuman Temple, Waluj';
  bool _useRadiusMode = true;
  int _travelRadiusKm = 10;
  final Set<String> _serviceVillageIds = <String>{'v-waluj', 'v-cidco'};

  // Step 5: Hours & Charges
  final Set<int> _workingDays = <int>{0, 1, 2, 3, 4, 5, 6}; // 0=Mon..6=Sun
  bool _is24Hours = false;
  String _startTime = '08:00';
  String _endTime = '20:00';
  int _visitingCharge = 100;
  AkChargeType _serviceChargeType = AkChargeType.startingFrom;
  int? _serviceChargeAmount = 150;
  String _description =
      'Home wiring, ceiling fans, inverter setup and fault checking.';

  // Step 6: Work photos & optional identity documents
  final List<String> _workPhotos = <String>[
    'mcb_board_waluj.jpg',
    'inverter_setup.jpg',
  ];
  final List<String> _identityDocs = <String>[
    'masked_aadhaar_xxxx_4821.jpg',
  ];

  // Step 7: Consents & 18+ declaration
  bool _whatsappEnabled = true;
  bool _whatsappSameAsMobile = true;
  String _whatsappNumber = '';
  bool _callConsent = true;
  bool _whatsappConsent = true;
  bool _isAdultDeclared = true;

  // Dashboard / Lifecycle
  AkProfileStatus _profileStatus = AkProfileStatus.approved;
  String _workerCode = 'AK-MH-000123';
  AkVerificationLevel _verificationLevel = AkVerificationLevel.idChecked;
  AkAvailability _availability = AkAvailability.available;
  int _profileViews = 148;
  int _callTaps = 34;
  int _whatsappTaps = 19;

  // Items waiting for admin re-approval (FR-017: last approved stays public).
  final Set<String> _pendingApprovalItems = <String>{};

  // Getters
  int get draftStep => _draftStep;
  bool get hasStartedDraft => _hasStartedDraft;
  bool get otpVerified => _otpVerified;
  String get mobile => _mobile;
  String get fullName => _fullName;
  String get photoLabel => _photoLabel;
  bool get hasPhoto => _hasPhoto;
  String get gender => _gender;
  DateTime? get dob => _dob;
  Set<String> get selectedCategoryIds => Set.unmodifiable(_selectedCategoryIds);
  Set<String> get selectedSubcategoryIds =>
      Set.unmodifiable(_selectedSubcategoryIds);
  String get primarySubcategoryId => _primarySubcategoryId;
  int get experienceYears => _experienceYears;
  String get baseVillageId => _baseVillageId;
  String get pincode => _pincode;
  String get privateAddress => _privateAddress;
  bool get useRadiusMode => _useRadiusMode;
  int get travelRadiusKm => _travelRadiusKm;
  Set<String> get serviceVillageIds => Set.unmodifiable(_serviceVillageIds);
  Set<int> get workingDays => Set.unmodifiable(_workingDays);
  bool get is24Hours => _is24Hours;
  String get startTime => _startTime;
  String get endTime => _endTime;
  int get visitingCharge => _visitingCharge;
  AkChargeType get serviceChargeType => _serviceChargeType;
  int? get serviceChargeAmount => _serviceChargeAmount;
  String get description => _description;
  List<String> get workPhotos => List.unmodifiable(_workPhotos);
  List<String> get identityDocs => List.unmodifiable(_identityDocs);
  bool get whatsappEnabled => _whatsappEnabled;
  bool get whatsappSameAsMobile => _whatsappSameAsMobile;
  String get whatsappNumber => _whatsappNumber;
  bool get callConsent => _callConsent;
  bool get whatsappConsent => _whatsappConsent;
  bool get isAdultDeclared => _isAdultDeclared;
  AkProfileStatus get profileStatus => _profileStatus;
  String get workerCode => _workerCode;
  AkVerificationLevel get verificationLevel => _verificationLevel;
  AkAvailability get availability => _availability;
  int get profileViews => _profileViews;
  int get callTaps => _callTaps;
  int get whatsappTaps => _whatsappTaps;
  Set<String> get pendingApprovalItems =>
      Set.unmodifiable(_pendingApprovalItems);

  bool isWaitingApproval(String section) =>
      _pendingApprovalItems.contains(section);

  void startNewRegistration({String? prefillMobile}) {
    _hasStartedDraft = true;
    _draftStep = 1;
    _otpVerified = false;
    if (prefillMobile != null && prefillMobile.isNotEmpty) {
      _mobile = prefillMobile;
      _otpVerified = true;
      _draftStep = 2;
    }
    _callConsent = false;
    _whatsappConsent = false;
    _isAdultDeclared = false;
    _profileStatus = AkProfileStatus.draft;
    notifyListeners();
  }

  void setDraftStep(int step) {
    _draftStep = step.clamp(1, 7);
    notifyListeners();
  }

  void verifyStep1Otp(String mobile) {
    _mobile = mobile;
    _otpVerified = true;
    if (_whatsappSameAsMobile) _whatsappNumber = mobile;
    notifyListeners();
  }

  void updatePersonalInfo({
    required String name,
    required bool hasPhoto,
    required String photoLabel,
    required String gender,
    DateTime? dob,
    bool markReapproval = false,
  }) {
    final nameChanged = name.trim() != _fullName;
    final photoChanged = hasPhoto != _hasPhoto || photoLabel != _photoLabel;
    _fullName = name.trim();
    _hasPhoto = hasPhoto;
    _photoLabel = photoLabel;
    _gender = gender;
    _dob = dob;
    if (markReapproval && (nameChanged || photoChanged)) {
      if (nameChanged) _pendingApprovalItems.add('name');
      if (photoChanged) _pendingApprovalItems.add('photo');
    }
    notifyListeners();
  }

  void toggleCategory(String categoryId) {
    if (_selectedCategoryIds.contains(categoryId)) {
      if (_selectedCategoryIds.length > 1) {
        _selectedCategoryIds.remove(categoryId);
      }
    } else if (_selectedCategoryIds.length < 3) {
      _selectedCategoryIds.add(categoryId);
    }
    notifyListeners();
  }

  void toggleSubcategory(String subcategoryId, {bool markReapproval = false}) {
    if (_selectedSubcategoryIds.contains(subcategoryId)) {
      if (_selectedSubcategoryIds.length > 1) {
        _selectedSubcategoryIds.remove(subcategoryId);
        if (_primarySubcategoryId == subcategoryId) {
          _primarySubcategoryId = _selectedSubcategoryIds.first;
        }
      }
    } else if (_selectedSubcategoryIds.length < 8) {
      _selectedSubcategoryIds.add(subcategoryId);
    }
    if (markReapproval) _pendingApprovalItems.add('services');
    notifyListeners();
  }

  void setPrimarySubcategory(String subcategoryId) {
    _selectedSubcategoryIds.add(subcategoryId);
    _primarySubcategoryId = subcategoryId;
    notifyListeners();
  }

  void setExperienceYears(int years) {
    _experienceYears = years.clamp(0, 60);
    notifyListeners();
  }

  void updateLocation({
    required String baseVillageId,
    required String pincode,
    required String privateAddress,
    required bool useRadiusMode,
    required int travelRadiusKm,
  }) {
    _baseVillageId = baseVillageId;
    _pincode = pincode;
    _privateAddress = privateAddress.trim();
    _useRadiusMode = useRadiusMode;
    _travelRadiusKm = travelRadiusKm.clamp(1, 50);
    notifyListeners();
  }

  void toggleServiceVillage(String villageId) {
    if (_serviceVillageIds.contains(villageId)) {
      if (_serviceVillageIds.length > 1) _serviceVillageIds.remove(villageId);
    } else if (_serviceVillageIds.length < 30) {
      _serviceVillageIds.add(villageId);
    }
    notifyListeners();
  }

  void toggleWorkingDay(int dayIndex) {
    if (_workingDays.contains(dayIndex)) {
      if (_workingDays.length > 1) _workingDays.remove(dayIndex);
    } else {
      _workingDays.add(dayIndex);
    }
    notifyListeners();
  }

  void updateHoursAndCharges({
    required bool is24Hours,
    required String startTime,
    required String endTime,
    required int visitingCharge,
    required AkChargeType serviceChargeType,
    int? serviceChargeAmount,
    required String description,
  }) {
    _is24Hours = is24Hours;
    _startTime = startTime;
    _endTime = endTime;
    _visitingCharge = visitingCharge.clamp(0, 5000);
    _serviceChargeType = serviceChargeType;
    _serviceChargeAmount = serviceChargeAmount;
    _description = description.trim();
    notifyListeners();
  }

  void addWorkPhoto(String label) {
    if (_workPhotos.length >= 10) return;
    _workPhotos.add(label);
    notifyListeners();
  }

  void removeWorkPhoto(int index) {
    if (index >= 0 && index < _workPhotos.length) {
      _workPhotos.removeAt(index);
      notifyListeners();
    }
  }

  void addIdentityDoc(String label, {bool markReapproval = false}) {
    _identityDocs.add(label);
    if (markReapproval) _pendingApprovalItems.add('documents');
    notifyListeners();
  }

  void removeIdentityDoc(int index) {
    if (index >= 0 && index < _identityDocs.length) {
      _identityDocs.removeAt(index);
      notifyListeners();
    }
  }

  void updateConsents({
    required bool whatsappEnabled,
    required bool whatsappSameAsMobile,
    required String whatsappNumber,
    required bool callConsent,
    required bool whatsappConsent,
    required bool isAdultDeclared,
  }) {
    _whatsappEnabled = whatsappEnabled;
    _whatsappSameAsMobile = whatsappSameAsMobile;
    _whatsappNumber = whatsappNumber.trim();
    _callConsent = callConsent;
    _whatsappConsent = whatsappEnabled ? whatsappConsent : false;
    _isAdultDeclared = isAdultDeclared;
    notifyListeners();
  }

  void submitForApproval() {
    _profileStatus = AkProfileStatus.pending;
    _verificationLevel = AkVerificationLevel.none;
    _workerCode = 'AK-MH-PENDING';
    notifyListeners();
  }

  void setAvailability(AkAvailability availability) {
    _availability = availability;
    notifyListeners();
  }

  void togglePauseProfile() {
    if (_profileStatus == AkProfileStatus.approved) {
      _profileStatus = AkProfileStatus.paused;
    } else if (_profileStatus == AkProfileStatus.paused) {
      _profileStatus = AkProfileStatus.approved;
    }
    notifyListeners();
  }

  /// Demo helper so reviewers can inspect all 7 SRS 12.4 profile states.
  void setDemoStatus(AkProfileStatus status) {
    _profileStatus = status;
    if (status == AkProfileStatus.approved) {
      _workerCode = 'AK-MH-000123';
      _verificationLevel = AkVerificationLevel.idChecked;
    } else if (status == AkProfileStatus.pending) {
      _verificationLevel = AkVerificationLevel.none;
    }
    notifyListeners();
  }

  void markItemWaitingApproval(String key) {
    _pendingApprovalItems.add(key);
    notifyListeners();
  }
}
