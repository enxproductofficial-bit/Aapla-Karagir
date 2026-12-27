import 'package:flutter/widgets.dart';

/// Multilingual strings for Prompt 3 Worker Registration (7 steps),
/// Worker Dashboard (7 lifecycle states), and Profile Management.
/// Full parity across Marathi (mr), Hindi (hi), and English (en).
class AkWorkerStrings {
  AkWorkerStrings(this.locale);

  final Locale locale;

  static AkWorkerStrings of(BuildContext context) {
    return AkWorkerStrings(Localizations.localeOf(context));
  }

  String _g(String key, [Map<String, String> params = const {}]) {
    final table = switch (locale.languageCode) {
      'mr' => _mr,
      'hi' => _hi,
      _ => _en,
    };
    var value = table[key] ?? _en[key] ?? key;
    for (final e in params.entries) {
      value = value.replaceAll('{${e.key}}', e.value);
    }
    return value;
  }

  String get regTitle => _g('regTitle');
  String get saveAndContinue => _g('saveAndContinue');
  String get submitProfile => _g('submitProfile');
  String get previousStep => _g('previousStep');
  String get step1Title => _g('step1Title');
  String get step2Title => _g('step2Title');
  String get step3Title => _g('step3Title');
  String get step4Title => _g('step4Title');
  String get step5Title => _g('step5Title');
  String get step6Title => _g('step6Title');
  String get step7Title => _g('step7Title');

  String get otpVerifiedBadge => _g('otpVerifiedBadge');
  String get fullNameLabel => _g('fullNameLabel');
  String get fullNameError => _g('fullNameError');
  String get profilePhotoLabel => _g('profilePhotoLabel');
  String get photoRuleHint => _g('photoRuleHint');
  String get addPhotoBtn => _g('addPhotoBtn');
  String get photoRequiredError => _g('photoRequiredError');
  String get genderOptionalLabel => _g('genderOptionalLabel');
  String get genderFemale => _g('genderFemale');
  String get genderMale => _g('genderMale');
  String get genderOther => _g('genderOther');
  String get genderPreferNot => _g('genderPreferNot');
  String get dobOptionalLabel => _g('dobOptionalLabel');
  String get dobPickBtn => _g('dobPickBtn');
  String get dobUnderAgeError => _g('dobUnderAgeError');

  String get pickCategoriesHint => _g('pickCategoriesHint');
  String get pickSubcategoriesHint => _g('pickSubcategoriesHint');
  String get markPrimaryLabel => _g('markPrimaryLabel');
  String get experienceLabel => _g('experienceLabel');
  String get experienceError => _g('experienceError');

  String get baseLocationLabel => _g('baseLocationLabel');
  String get privateAddressLabel => _g('privateAddressLabel');
  String get privateAddressHint => _g('privateAddressHint');
  String get privateAddressError => _g('privateAddressError');
  String get pinMismatchWarning => _g('pinMismatchWarning');
  String get serviceAreasModeRadius => _g('serviceAreasModeRadius');
  String get serviceAreasModeVillages => _g('serviceAreasModeVillages');
  String get travelRadiusLabel => _g('travelRadiusLabel');

  String get workingDaysLabel => _g('workingDaysLabel');
  String get open24HoursLabel => _g('open24HoursLabel');
  String get startTimeLabel => _g('startTimeLabel');
  String get endTimeLabel => _g('endTimeLabel');
  String get visitingChargeLabel => _g('visitingChargeLabel');
  String get visitingChargeHint => _g('visitingChargeHint');
  String get visitingChargeError => _g('visitingChargeError');
  String get serviceChargeOptional => _g('serviceChargeOptional');
  String get chargeTypeFixed => _g('chargeTypeFixed');
  String get chargeTypeFrom => _g('chargeTypeFrom');
  String get chargeTypeInspection => _g('chargeTypeInspection');
  String get descriptionLabel => _g('descriptionLabel');
  String get descriptionHint => _g('descriptionHint');
  String get descriptionBlockedError => _g('descriptionBlockedError');

  String get workPhotosTitle => _g('workPhotosTitle');
  String get workPhotosHint => _g('workPhotosHint');
  String get addWorkPhotoBtn => _g('addWorkPhotoBtn');
  String get identityDocsTitle => _g('identityDocsTitle');
  String get maskedAadhaarNotice => _g('maskedAadhaarNotice');
  String get uploadDocBtn => _g('uploadDocBtn');
  String get neverFullAadhaarNote => _g('neverFullAadhaarNote');
  String get removeLabel => _g('removeLabel');

  String get whatsappNumberLabel => _g('whatsappNumberLabel');
  String get hasWhatsappToggle => _g('hasWhatsappToggle');
  String get sameAsMobileLabel => _g('sameAsMobileLabel');
  String get consentCallLabel => _g('consentCallLabel');
  String get consentWhatsappLabel => _g('consentWhatsappLabel');
  String get dialKeepPlainNotice => _g('dialKeepPlainNotice');
  String get noConsentMvpWarning => _g('noConsentMvpWarning');
  String get adultDeclarationLabel => _g('adultDeclarationLabel');
  String get adultDeclarationError => _g('adultDeclarationError');
  String get reviewSummaryTitle => _g('reviewSummaryTitle');
  String get submittedSuccessMsg => _g('submittedSuccessMsg');

  String get dashTitle => _g('dashTitle');
  String get availabilitySwitchTitle => _g('availabilitySwitchTitle');
  String get availableSub => _g('availableSub');
  String get notAvailableSub => _g('notAvailableSub');
  String get profileViewsLabel => _g('profileViewsLabel');
  String get callTapsLabel => _g('callTapsLabel');
  String get whatsappTapsLabel => _g('whatsappTapsLabel');
  String get tapDisclaimer => _g('tapDisclaimer');
  String get editProfileBtn => _g('editProfileBtn');
  String get shareProfileBtn => _g('shareProfileBtn');
  String get pauseProfileBtn => _g('pauseProfileBtn');
  String get reactivateProfileBtn => _g('reactivateProfileBtn');
  String get switchToCustomerBtn => _g('switchToCustomerBtn');
  String get switchToWorkerBtn => _g('switchToWorkerBtn');
  String get demoStatusSwitcher => _g('demoStatusSwitcher');
  String get resumeDraftBtn => _g('resumeDraftBtn');
  String get resubmitBtn => _g('resubmitBtn');

  String get stateDraftDesc => _g('stateDraftDesc');
  String get statePendingDesc => _g('statePendingDesc');
  String get stateChangesDesc => _g('stateChangesDesc');
  String get stateApprovedDesc => _g('stateApprovedDesc');
  String get stateRejectedDesc => _g('stateRejectedDesc');
  String get statePausedDesc => _g('statePausedDesc');
  String get stateSuspendedDesc => _g('stateSuspendedDesc');

  String get manageTitle => _g('manageTitle');
  String get waitingApprovalBadge => _g('waitingApprovalBadge');
  String get reapprovalInfoBanner => _g('reapprovalInfoBanner');
  String get sectionServices => _g('sectionServices');
  String get sectionAreas => _g('sectionAreas');
  String get sectionChargesHours => _g('sectionChargesHours');
  String get sectionPhotos => _g('sectionPhotos');
  String get sectionDocuments => _g('sectionDocuments');
  String get sectionConsents => _g('sectionConsents');
  String get savedWaitingApprovalMsg => _g('savedWaitingApprovalMsg');
  String get savedLiveMsg => _g('savedLiveMsg');
  String get suspendedEditBlocked => _g('suspendedEditBlocked');
  String get dayShortList => _g('dayShortList');
  String get summaryServicesUnit => _g('summaryServicesUnit');
  String get summaryVillagesUnit => _g('summaryVillagesUnit');
  String get summaryPhotosUnit => _g('summaryPhotosUnit');
  String get summaryDocsUnit => _g('summaryDocsUnit');

  static const Map<String, String> _en = {
    'regTitle': 'Worker Registration',
    'saveAndContinue': 'Save & continue',
    'submitProfile': 'Submit for approval',
    'previousStep': 'Previous',
    'step1Title': 'Verify mobile number (OTP)',
    'step2Title': 'Name & profile photo',
    'step3Title': 'Services & experience',
    'step4Title': 'Base location & service areas',
    'step5Title': 'Working hours & charges',
    'step6Title': 'Work photos & optional ID',
    'step7Title': 'Consent, 18+ declaration & submit',
    'otpVerifiedBadge': 'Mobile number verified',
    'fullNameLabel': 'Full name',
    'fullNameError': 'Enter 3–80 letters (Devanagari or English).',
    'profilePhotoLabel': 'Profile photo (required)',
    'photoRuleHint': 'Clear face photo · JPG/PNG · min 400×400 px, compressed < 300 KB',
    'addPhotoBtn': 'Add photo',
    'photoRequiredError': 'Please add a profile photo before continuing.',
    'genderOptionalLabel': 'Gender (optional, private)',
    'genderFemale': 'Female',
    'genderMale': 'Male',
    'genderOther': 'Other',
    'genderPreferNot': 'Prefer not to say',
    'dobOptionalLabel': 'Date of birth (optional, private)',
    'dobPickBtn': 'Select date of birth',
    'dobUnderAgeError': 'Only adults aged 18 to 80 may register on Aapla Karagir.',
    'pickCategoriesHint': 'Select 1 to 3 categories',
    'pickSubcategoriesHint': 'Select up to 8 services & mark 1 as primary',
    'markPrimaryLabel': 'Primary',
    'experienceLabel': 'Years of experience (0–60)',
    'experienceError': 'Enter a whole number 0–60 (and ≤ age minus 14 if DOB is set).',
    'baseLocationLabel': 'Base village / city',
    'privateAddressLabel': 'Full address (private — never shown publicly)',
    'privateAddressHint': 'House/plot, lane, landmark (10–250 chars)',
    'privateAddressError': 'Enter 10 to 250 characters.',
    'pinMismatchWarning': 'Note: PIN does not match the selected village. Please double-check.',
    'serviceAreasModeRadius': 'Travel radius (1–50 km)',
    'serviceAreasModeVillages': 'Pick villages (up to 30)',
    'travelRadiusLabel': 'Service radius',
    'workingDaysLabel': 'Working days',
    'open24HoursLabel': 'Available 24 hours',
    'startTimeLabel': 'Start time',
    'endTimeLabel': 'End time',
    'visitingChargeLabel': 'Visiting charge (₹)',
    'visitingChargeHint': '0 shows as Free (max ₹5,000)',
    'visitingChargeError': 'Enter an amount from ₹0 to ₹5,000.',
    'serviceChargeOptional': 'Typical service charge (optional, ₹0–₹1,00,000)',
    'chargeTypeFixed': 'Fixed',
    'chargeTypeFrom': 'Starting from',
    'chargeTypeInspection': 'On inspection',
    'descriptionLabel': 'About your work (optional, max 500 chars)',
    'descriptionHint': 'Describe your skills (do not include phone numbers or links)',
    'descriptionBlockedError': 'Remove phone numbers or web links from the description.',
    'workPhotosTitle': 'Work photos (optional, up to 10)',
    'workPhotosHint': 'Location metadata is automatically stripped before upload.',
    'addWorkPhotoBtn': 'Add work photo',
    'identityDocsTitle': 'Identity documents (optional, private)',
    'maskedAadhaarNotice': 'To get the Level 2 ID-checked badge, upload a MASKED Aadhaar copy (first 8 digits hidden) or Voter ID.',
    'uploadDocBtn': 'Upload masked ID copy',
    'neverFullAadhaarNote': 'We never ask for or store your full Aadhaar number.',
    'removeLabel': 'Remove',
    'whatsappNumberLabel': 'WhatsApp number',
    'hasWhatsappToggle': 'I use WhatsApp on this number',
    'sameAsMobileLabel': 'Same as mobile number',
    'consentCallLabel': 'I agree to show my mobile number to signed-in customers for phone calls.',
    'consentWhatsappLabel': 'I agree to show my WhatsApp number to signed-in customers for WhatsApp messages.',
    'dialKeepPlainNotice': 'Important: Once a customer dials your number, they can see and keep it. Withdrawing consent stops future display, but cannot erase numbers already saved by others.',
    'noConsentMvpWarning': 'In Phase 1 (MVP), please allow at least Call or WhatsApp so customers can reach you.',
    'adultDeclarationLabel': 'I declare that I am 18 years of age or older.',
    'adultDeclarationError': 'You must confirm that you are 18 or older to submit.',
    'reviewSummaryTitle': 'Quick review before submitting',
    'submittedSuccessMsg': 'Profile submitted! Status is now Pending review (usually within 24 working hours).',
    'dashTitle': 'Worker Dashboard',
    'availabilitySwitchTitle': 'Available for work',
    'availableSub': 'Shown first to nearby customers searching your service.',
    'notAvailableSub': 'Shown below available workers.',
    'profileViewsLabel': 'Profile views',
    'callTapsLabel': 'Call taps',
    'whatsappTapsLabel': 'WhatsApp taps',
    'tapDisclaimer': 'Counts show button taps, not whether a call connected.',
    'editProfileBtn': 'Edit profile',
    'shareProfileBtn': 'Share my profile',
    'pauseProfileBtn': 'Pause profile',
    'reactivateProfileBtn': 'Reactivate profile',
    'switchToCustomerBtn': 'Switch to Customer view',
    'switchToWorkerBtn': 'Worker dashboard & registration',
    'demoStatusSwitcher': 'Preview all 7 profile states (demo)',
    'resumeDraftBtn': 'Resume registration draft',
    'resubmitBtn': 'Edit & resubmit',
    'stateDraftDesc': 'Your registration is saved as a draft and is not visible to customers yet.',
    'statePendingDesc': 'Your profile is under admin review (usually within 24 working hours). Hidden until approved.',
    'stateChangesDesc': 'Admin reason: "Profile photo is unclear. Please upload a brighter face photo."',
    'stateApprovedDesc': 'Your profile is live and visible to nearby customers.',
    'stateRejectedDesc': 'Admin reason: "Duplicate mobile registration detected." Contact support if this is a mistake.',
    'statePausedDesc': 'You paused your profile. It is hidden from customer search until you reactivate.',
    'stateSuspendedDesc': 'Admin reason: "Pending investigation of complaint CMP-2027-00078." Editing is disabled.',
    'manageTitle': 'Manage Worker Profile',
    'waitingApprovalBadge': 'Waiting for approval',
    'reapprovalInfoBanner': 'Changes to your name, photo, services, or documents need re-approval. Your last approved version stays public.',
    'sectionServices': 'Services & experience',
    'sectionAreas': 'Base location & service areas',
    'sectionChargesHours': 'Working hours & charges',
    'sectionPhotos': 'Work photos',
    'sectionDocuments': 'Identity documents (masked only)',
    'sectionConsents': 'Call & WhatsApp consents',
    'savedWaitingApprovalMsg': 'Saved! Marked "Waiting for approval" — last approved version stays live.',
    'savedLiveMsg': 'Changes saved and updated.',
    'suspendedEditBlocked': 'Editing is blocked while your profile is suspended.',
    'dayShortList': 'Mon,Tue,Wed,Thu,Fri,Sat,Sun',
    'summaryServicesUnit': 'services',
    'summaryVillagesUnit': 'villages',
    'summaryPhotosUnit': 'photos',
    'summaryDocsUnit': 'doc(s)',
  };

  static const Map<String, String> _mr = {
    'regTitle': 'कारागीर नोंदणी',
    'saveAndContinue': 'जतन करा आणि पुढे जा',
    'submitProfile': 'मंजुरीसाठी पाठवा',
    'previousStep': 'मागे',
    'step1Title': 'मोबाईल क्रमांक पडताळणी (OTP)',
    'step2Title': 'नाव आणि प्रोफाइल फोटो',
    'step3Title': 'सेवा आणि अनुभव',
    'step4Title': 'मूळ गाव आणि सेवा क्षेत्रे',
    'step5Title': 'कामाची वेळ आणि शुल्क',
    'step6Title': 'कामाचे फोटो आणि ऐच्छिक कागदपत्रे',
    'step7Title': 'संमती, १८+ घोषणा आणि सबमिट',
    'otpVerifiedBadge': 'मोबाईल क्रमांक पडताळणी झाली',
    'fullNameLabel': 'पूर्ण नाव',
    'fullNameError': '३ ते ८० अक्षरे टाका (मराठी किंवा इंग्रजी).',
    'profilePhotoLabel': 'प्रोफाइल फोटो (आवश्यक)',
    'photoRuleHint': 'स्पष्ट चेहऱ्याचा फोटो · JPG/PNG · किमान 400×400 px',
    'addPhotoBtn': 'फोटो जोडा',
    'photoRequiredError': 'पुढे जाण्यापूर्वी कृपया प्रोफाइल फोटो जोडा.',
    'genderOptionalLabel': 'लिंग (ऐच्छिक, खाजगी)',
    'genderFemale': 'स्त्री',
    'genderMale': 'पुरुष',
    'genderOther': 'इतर',
    'genderPreferNot': 'सांगू इच्छित नाही',
    'dobOptionalLabel': 'जन्मतारीख (ऐच्छिक, खाजगी)',
    'dobPickBtn': 'जन्मतारीख निवडा',
    'dobUnderAgeError': 'फक्त १८ ते ८० वयोगटातील व्यक्तीच नोंदणी करू शकतात.',
    'pickCategoriesHint': '१ ते ३ सेवा वर्ग निवडा',
    'pickSubcategoriesHint': 'कमाल ८ उपसेवा निवडा व १ मुख्य म्हणून चिन्हांकित करा',
    'markPrimaryLabel': 'मुख्य',
    'experienceLabel': 'अनुभव (वर्षे, ०–६०)',
    'experienceError': '० ते ६० मधील पूर्ण संख्या टाका (वयापेक्षा १४ ने कमी).',
    'baseLocationLabel': 'मूळ गाव / शहर',
    'privateAddressLabel': 'पूर्ण पत्ता (खाजगी — सार्वजनिक नाही)',
    'privateAddressHint': 'घर/प्लॉट, रस्ता, खूण (१०–२५० अक्षरे)',
    'privateAddressError': '१० ते २५० अक्षरे लिहा.',
    'pinMismatchWarning': 'सूचना: पिन कोड निवडलेल्या गावाशी जुळत नाही. कृपया तपासा.',
    'serviceAreasModeRadius': 'प्रवास अंतर (१–५० कि.मी.)',
    'serviceAreasModeVillages': 'गावे निवडा (कमाल ३०)',
    'travelRadiusLabel': 'सेवा अंतर',
    'workingDaysLabel': 'कामाचे दिवस',
    'open24HoursLabel': '२४ तास उपलब्ध',
    'startTimeLabel': 'सुरुवातीची वेळ',
    'endTimeLabel': 'बंद होण्याची वेळ',
    'visitingChargeLabel': 'भेट शुल्क (₹)',
    'visitingChargeHint': '० टाकल्यास मोफत दिसेल (कमाल ₹५,०००)',
    'visitingChargeError': '₹० ते ₹५,००० मधील रक्कम टाका.',
    'serviceChargeOptional': 'कामाचे अंदाजे शुल्क (ऐच्छिक, ₹०–₹१,००,०००)',
    'chargeTypeFixed': 'निश्चित',
    'chargeTypeFrom': 'पासून',
    'chargeTypeInspection': 'तपासणीनंतर',
    'descriptionLabel': 'तुमच्या कामाबद्दल (ऐच्छिक, कमाल ५०० अक्षरे)',
    'descriptionHint': 'कौशल्यांची माहिती लिहा (फोन नंबर किंवा लिंक टाकू नका)',
    'descriptionBlockedError': 'वर्णनातून फोन नंबर किंवा वेब लिंक काढून टाका.',
    'workPhotosTitle': 'कामाचे फोटो (ऐच्छिक, कमाल १०)',
    'workPhotosHint': 'अपलोडपूर्वी लोकेशन माहिती आपोआप काढली जाते.',
    'addWorkPhotoBtn': 'कामाचा फोटो जोडा',
    'identityDocsTitle': 'ओळखपत्र (ऐच्छिक, खाजगी)',
    'maskedAadhaarNotice': 'ओळखपत्र तपासणी बॅजसाठी फक्त "मास्क केलेली" आधार प्रत (पहिले ८ अंक लपवलेले) किंवा मतदान ओळखपत्र अपलोड करा.',
    'uploadDocBtn': 'मास्क केलेले ओळखपत्र अपलोड करा',
    'neverFullAadhaarNote': 'आम्ही कधीही पूर्ण आधार क्रमांक विचारत किंवा साठवत नाही.',
    'removeLabel': 'काढा',
    'whatsappNumberLabel': 'WhatsApp क्रमांक',
    'hasWhatsappToggle': 'या क्रमांकावर WhatsApp आहे',
    'sameAsMobileLabel': 'मोबाईल क्रमांकासारखाच',
    'consentCallLabel': 'लॉगिन केलेल्या ग्राहकांना कॉलसाठी माझा मोबाईल क्रमांक दाखवण्यास माझी संमती आहे.',
    'consentWhatsappLabel': 'लॉगिन केलेल्या ग्राहकांना WhatsApp साठी माझा क्रमांक दाखवण्यास माझी संमती आहे.',
    'dialKeepPlainNotice': 'महत्त्वाचे: ग्राहकाने एकदा कॉल केल्यावर तो तुमचा क्रमांक पाहू व जतन करू शकतो. संमती मागे घेतल्यास पुढे नंबर दिसणार नाही, पण इतरांनी आधी सेव्ह केलेले नंबर हटवता येत नाहीत.',
    'noConsentMvpWarning': 'टप्पा १ (MVP) मध्ये ग्राहकांना संपर्क साधण्यासाठी किमान कॉल किंवा WhatsApp ची संमती द्या.',
    'adultDeclarationLabel': 'मी १८ वर्षे किंवा त्यापेक्षा मोठा/मोठी आहे असे घोषित करतो/करते.',
    'adultDeclarationError': 'सबमिट करण्यासाठी १८+ घोषणा निवडणे आवश्यक आहे.',
    'reviewSummaryTitle': 'सबमिट करण्यापूर्वी संक्षिप्त आढावा',
    'submittedSuccessMsg': 'प्रोफाइल पाठवले! स्थिती आता मंजुरीच्या प्रतीक्षेत आहे (सामान्यतः २४ तासांत).',
    'dashTitle': 'कारागीर डॅशबोर्ड',
    'availabilitySwitchTitle': 'कामासाठी उपलब्ध',
    'availableSub': 'जवळच्या ग्राहकांच्या शोधात वर दाखवले जाते.',
    'notAvailableSub': 'उपलब्ध कारागीरांच्या खाली दाखवले जाते.',
    'profileViewsLabel': 'प्रोफाइल पाहिले',
    'callTapsLabel': 'कॉल टॅप्स',
    'whatsappTapsLabel': 'WhatsApp टॅप्स',
    'tapDisclaimer': 'ही संख्या फक्त बटण दाबल्याची आहे, कॉल जोडला गेल्याची नाही.',
    'editProfileBtn': 'प्रोफाइल बदला',
    'shareProfileBtn': 'प्रोफाइल शेअर करा',
    'pauseProfileBtn': 'प्रोफाइल थांबवा',
    'reactivateProfileBtn': 'पुन्हा सुरू करा',
    'switchToCustomerBtn': 'ग्राहक दृश्य उघडा',
    'switchToWorkerBtn': 'कारागीर डॅशबोर्ड व नोंदणी',
    'demoStatusSwitcher': 'सर्व ७ प्रोफाइल स्थिती पहा (डेमो)',
    'resumeDraftBtn': 'मसुदा पूर्ण करा',
    'resubmitBtn': 'बदला व पुन्हा पाठवा',
    'stateDraftDesc': 'तुमची नोंदणी मसुदा म्हणून जतन आहे, ग्राहकांना अजून दिसत नाही.',
    'statePendingDesc': 'तुमचे प्रोफाइल अ‍ॅडमिन तपासणीत आहे (सामान्यतः २४ तास). मंजुरीपर्यंत लपवले आहे.',
    'stateChangesDesc': 'अ‍ॅडमिन कारण: "प्रोफाइल फोटो अस्पष्ट आहे. कृपया स्पष्ट फोटो अपलोड करा."',
    'stateApprovedDesc': 'तुमचे प्रोफाइल लाईव्ह आहे आणि जवळच्या ग्राहकांना दिसत आहे.',
    'stateRejectedDesc': 'अ‍ॅडमिन कारण: "दुबार नोंदणी आढळली." चूक असल्यास सपोर्टशी संपर्क साधा.',
    'statePausedDesc': 'तुम्ही प्रोफाइल तात्पुरते थांबवले आहे. पुन्हा सुरू करेपर्यंत शोधात दिसणार नाही.',
    'stateSuspendedDesc': 'अ‍ॅडमिन कारण: "तक्रार CMP-2027-00078 ची चौकशी सुरू." बदल करता येत नाहीत.',
    'manageTitle': 'कारागीर प्रोफाइल व्यवस्थापन',
    'waitingApprovalBadge': 'मंजुरीच्या प्रतीक्षेत',
    'reapprovalInfoBanner': 'नाव, फोटो, सेवा किंवा कागदपत्रांतील बदलांना पुन्हा मंजुरी लागते. जुने मंजूर प्रोफाइल लाईव्ह राहते.',
    'sectionServices': 'सेवा आणि अनुभव',
    'sectionAreas': 'मूळ गाव आणि सेवा क्षेत्रे',
    'sectionChargesHours': 'कामाची वेळ आणि शुल्क',
    'sectionPhotos': 'कामाचे फोटो',
    'sectionDocuments': 'ओळखपत्रे (फक्त मास्क प्रत)',
    'sectionConsents': 'कॉल व WhatsApp संमती',
    'savedWaitingApprovalMsg': 'जतन झाले! "मंजुरीच्या प्रतीक्षेत" चिन्हांकित — जुनी माहिती लाईव्ह राहते.',
    'savedLiveMsg': 'बदल यशस्वीरित्या जतन झाले.',
    'suspendedEditBlocked': 'प्रोफाइल निलंबित असताना बदल करता येत नाहीत.',
    'dayShortList': 'सोम,मंगळ,बुध,गुरु,शुक्र,शनि,रवि',
    'summaryServicesUnit': 'सेवा',
    'summaryVillagesUnit': 'गावे',
    'summaryPhotosUnit': 'फोटो',
    'summaryDocsUnit': 'कागदपत्रे',
  };

  static const Map<String, String> _hi = {
    'regTitle': 'कारीगर पंजीकरण',
    'saveAndContinue': 'सहेजें और आगे बढ़ें',
    'submitProfile': 'समीक्षा के लिए भेजें',
    'previousStep': 'पिछला',
    'step1Title': 'मोबाइल नंबर सत्यापन (OTP)',
    'step2Title': 'नाम और प्रोफ़ाइल फ़ोटो',
    'step3Title': 'सेवाएं और अनुभव',
    'step4Title': 'मूल गांव और सेवा क्षेत्र',
    'step5Title': 'कार्य समय और शुल्क',
    'step6Title': 'काम की फ़ोटो और वैकल्पिक दस्तावेज़',
    'step7Title': 'सहमति, 18+ घोषणा और सबमिट',
    'otpVerifiedBadge': 'मोबाइल नंबर सत्यापित',
    'fullNameLabel': 'पूरा नाम',
    'fullNameError': '3–80 अक्षर दर्ज करें (देवनागरी या अंग्रेज़ी)।',
    'profilePhotoLabel': 'प्रोफ़ाइल फ़ोटो (आवश्यक)',
    'photoRuleHint': 'साफ़ चेहरा · JPG/PNG · न्यूनतम 400×400 px',
    'addPhotoBtn': 'फ़ोटो जोड़ें',
    'photoRequiredError': 'आगे बढ़ने से पहले कृपया प्रोफ़ाइल फ़ोटो जोड़ें।',
    'genderOptionalLabel': 'लिंग (वैकल्पिक, निजी)',
    'genderFemale': 'महिला',
    'genderMale': 'पुरुष',
    'genderOther': 'अन्य',
    'genderPreferNot': 'बताना नहीं चाहते',
    'dobOptionalLabel': 'जन्मतिथि (वैकल्पिक, निजी)',
    'dobPickBtn': 'जन्मतिथि चुनें',
    'dobUnderAgeError': 'केवल 18 से 80 वर्ष की आयु के व्यक्ति पंजीकरण कर सकते हैं।',
    'pickCategoriesHint': '1 से 3 श्रेणी चुनें',
    'pickSubcategoriesHint': 'अधिकतम 8 सेवाएं चुनें और 1 मुख्य चिह्नित करें',
    'markPrimaryLabel': 'मुख्य',
    'experienceLabel': 'अनुभव (वर्ष, 0–60)',
    'experienceError': '0–60 के बीच पूर्ण संख्या दर्ज करें।',
    'baseLocationLabel': 'मूल गांव / शहर',
    'privateAddressLabel': 'पूरा पता (निजी — सार्वजनिक नहीं)',
    'privateAddressHint': 'मकान/प्लॉट, गली, पहचान (10–250 अक्षर)',
    'privateAddressError': '10 से 250 अक्षर दर्ज करें।',
    'pinMismatchWarning': 'ध्यान दें: पिन चुने हुए गांव से मेल नहीं खाता। कृपया जांचें।',
    'serviceAreasModeRadius': 'यात्रा दायरा (1–50 कि.मी.)',
    'serviceAreasModeVillages': 'गांव चुनें (अधिकतम 30)',
    'travelRadiusLabel': 'सेवा दायरा',
    'workingDaysLabel': 'कार्य दिवस',
    'open24HoursLabel': '24 घंटे उपलब्ध',
    'startTimeLabel': 'शुरुआत का समय',
    'endTimeLabel': 'समाप्ति का समय',
    'visitingChargeLabel': 'विज़िट शुल्क (₹)',
    'visitingChargeHint': '0 का अर्थ निःशुल्क (अधिकतम ₹5,000)',
    'visitingChargeError': '₹0 से ₹5,000 तक राशि दर्ज करें।',
    'serviceChargeOptional': 'अनुमानित सेवा शुल्क (वैकल्पिक, ₹0–₹1,00,000)',
    'chargeTypeFixed': 'निश्चित',
    'chargeTypeFrom': 'से शुरू',
    'chargeTypeInspection': 'जांच के बाद',
    'descriptionLabel': 'काम का परिचय (वैकल्पिक, अधिकतम 500 अक्षर)',
    'descriptionHint': 'कौशल लिखें (फ़ोन नंबर या लिंक न डालें)',
    'descriptionBlockedError': 'विवरण से फ़ोन नंबर या वेब लिंक हटाएं।',
    'workPhotosTitle': 'काम की फ़ोटो (वैकल्पिक, अधिकतम 10)',
    'workPhotosHint': 'अपलोड से पहले लोकेशन मेटाडेटा हटाया जाता है।',
    'addWorkPhotoBtn': 'काम की फ़ोटो जोड़ें',
    'identityDocsTitle': 'पहचान पत्र (वैकल्पिक, निजी)',
    'maskedAadhaarNotice': 'पहचान सत्यापित बैज के लिए केवल "मास्क किया हुआ" आधार (पहले 8 अंक छिपे) या वोटर आईडी अपलोड करें।',
    'uploadDocBtn': 'मास्क किया पहचान पत्र अपलोड करें',
    'neverFullAadhaarNote': 'हम कभी भी पूरा आधार नंबर नहीं मांगते या सहेजते।',
    'removeLabel': 'हटाएं',
    'whatsappNumberLabel': 'WhatsApp नंबर',
    'hasWhatsappToggle': 'इस नंबर पर WhatsApp है',
    'sameAsMobileLabel': 'मोबाइल नंबर जैसा ही',
    'consentCallLabel': 'लॉगिन किए गए ग्राहकों को कॉल के लिए मेरा मोबाइल नंबर दिखाने की सहमति है।',
    'consentWhatsappLabel': 'लॉगिन किए गए ग्राहकों को WhatsApp के लिए मेरा नंबर दिखाने की सहमति है।',
    'dialKeepPlainNotice': 'महत्वपूर्ण: एक बार कॉल डायल करने पर ग्राहक आपका नंबर देख और रख सकता है। सहमति वापस लेने से आगे प्रदर्शन रुकेगा, लेकिन पहले से सहेजे गए नंबर नहीं मिट सकते।',
    'noConsentMvpWarning': 'चरण 1 (MVP) में ग्राहकों के संपर्क के लिए कम से कम कॉल या WhatsApp की सहमति दें।',
    'adultDeclarationLabel': 'मैं घोषित करता/करती हूँ कि मेरी आयु 18 वर्ष या अधिक है।',
    'adultDeclarationError': 'सबमिट करने के लिए 18+ घोषणा आवश्यक है।',
    'reviewSummaryTitle': 'सबमिट से पहले संक्षिप्त समीक्षा',
    'submittedSuccessMsg': 'प्रोफ़ाइल जमा हो गया! स्थिति अब समीक्षाधीन है।',
    'dashTitle': 'कारीगर डैशबोर्ड',
    'availabilitySwitchTitle': 'काम के लिए उपलब्ध',
    'availableSub': 'स्थानीय ग्राहकों की खोज में पहले दिखाया जाएगा।',
    'notAvailableSub': 'उपलब्ध कारीगरों के नीचे दिखाया जाएगा।',
    'profileViewsLabel': 'प्रोफ़ाइल व्यूज',
    'callTapsLabel': 'कॉल टैप्स',
    'whatsappTapsLabel': 'WhatsApp टैप्स',
    'tapDisclaimer': 'यह संख्या केवल बटन टैप दिखाती है, कॉल कनेक्ट होना नहीं।',
    'editProfileBtn': 'प्रोफ़ाइल बदलें',
    'shareProfileBtn': 'प्रोफ़ाइल शेयर करें',
    'pauseProfileBtn': 'प्रोफ़ाइल रोकें',
    'reactivateProfileBtn': 'फिर चालू करें',
    'switchToCustomerBtn': 'ग्राहक दृश्य खोलें',
    'switchToWorkerBtn': 'कारीगर डैशबोर्ड व पंजीकरण',
    'demoStatusSwitcher': 'सभी 7 प्रोफ़ाइल स्थितियां देखें (डेमो)',
    'resumeDraftBtn': 'ड्राफ्ट पूरा करें',
    'resubmitBtn': 'बदलें और फिर भेजें',
    'stateDraftDesc': 'आपका पंजीकरण ड्राफ्ट के रूप में सहेजा गया है, अभी ग्राहकों को नहीं दिखता।',
    'statePendingDesc': 'आपका प्रोफ़ाइल समीक्षा में है (आमतौर पर 24 कार्य घंटे)।',
    'stateChangesDesc': 'एडमिन कारण: "प्रोफ़ाइल फ़ोटो साफ़ नहीं है। कृपया स्पष्ट फ़ोटो अपलोड करें।"',
    'stateApprovedDesc': 'आपका प्रोफ़ाइल लाइव है और आस-पास के ग्राहकों को दिख रहा है।',
    'stateRejectedDesc': 'एडमिन कारण: "डुप्लीकेट पंजीकरण मिला।" सहायता से संपर्क करें।',
    'statePausedDesc': 'आपने अपना प्रोफ़ाइल रोक दिया है। फिर चालू करने तक खोज में नहीं दिखेगा।',
    'stateSuspendedDesc': 'एडमिन कारण: "शिकायत CMP-2027-00078 की जांच चल रही है।" संपादन बंद है।',
    'manageTitle': 'कारीगर प्रोफ़ाइल प्रबंधन',
    'waitingApprovalBadge': 'मंज़ूरी की प्रतीक्षा में',
    'reapprovalInfoBanner': 'नाम, फ़ोटो, सेवाओं या दस्तावेज़ों में बदलाव के लिए पुनः मंज़ूरी चाहिए। पिछला मंज़ूर रूप लाइव रहता है।',
    'sectionServices': 'सेवाएं और अनुभव',
    'sectionAreas': 'मूल गांव और सेवा क्षेत्र',
    'sectionChargesHours': 'कार्य समय और शुल्क',
    'sectionPhotos': 'काम की फ़ोटो',
    'sectionDocuments': 'पहचान पत्र (केवल मास्क प्रति)',
    'sectionConsents': 'कॉल व WhatsApp सहमति',
    'savedWaitingApprovalMsg': 'सहेजा गया! "मंज़ूरी की प्रतीक्षा में" चिह्नित — पिछला रूप लाइव है।',
    'savedLiveMsg': 'बदलाव सहेजे गए।',
    'suspendedEditBlocked': 'प्रोफ़ाइल निलंबित होने पर संपादन बंद है।',
    'dayShortList': 'सोम,मंगल,बुध,गुरु,शुक्र,शनि,रवि',
    'summaryServicesUnit': 'सेवाएं',
    'summaryVillagesUnit': 'गांव',
    'summaryPhotosUnit': 'फ़ोटो',
    'summaryDocsUnit': 'दस्तावेज़',
  };
}
