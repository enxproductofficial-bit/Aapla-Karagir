import 'package:flutter/widgets.dart';

/// Multilingual strings for Prompt 2 Customer, Onboarding, Auth, Location,
/// Search, Worker Profile, Report, and Customer Profile screens.
/// Zero hard-coded text; falls back cleanly to English (NFR-011).
class AkCustomerStrings {
  AkCustomerStrings(this.locale);

  final Locale locale;

  static AkCustomerStrings of(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return AkCustomerStrings(locale);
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

  String get splashTagline => _g('splashTagline');
  String get splashLoading => _g('splashLoading');

  String get skip => _g('skip');
  String get next => _g('next');
  String get getStarted => _g('getStarted');
  String get back => _g('back');
  String get close => _g('close');
  String get save => _g('save');
  String get cancel => _g('cancel');
  String get editBtn => _g('editBtn');
  String get done => _g('done');
  String get confirm => _g('confirm');
  String get submit => _g('submit');

  String get onboardFindTitle => _g('onboardFindTitle');
  String get onboardFindBody => _g('onboardFindBody');
  String get onboardCallTitle => _g('onboardCallTitle');
  String get onboardCallBody => _g('onboardCallBody');
  String get onboardEarnTitle => _g('onboardEarnTitle');
  String get onboardEarnBody => _g('onboardEarnBody');

  String get chooseLanguageTitle => _g('chooseLanguageTitle');
  String get chooseLanguageSubtitle => _g('chooseLanguageSubtitle');
  String get continueBtn => _g('continueBtn');

  String get loginTitle => _g('loginTitle');
  String get loginSubtitle => _g('loginSubtitle');
  String get loginRequiredBanner => _g('loginRequiredBanner');
  String get privacyNoticeLink => _g('privacyNoticeLink');
  String get privacyNoticeTitle => _g('privacyNoticeTitle');
  String get privacyNoticeBody => _g('privacyNoticeBody');
  String get consentCheckboxLabel => _g('consentCheckboxLabel');
  String get consentRequiredError => _g('consentRequiredError');
  String get sendOtpBtn => _g('sendOtpBtn');
  String get verifyOtpBtn => _g('verifyOtpBtn');
  String get otpDemoHint => _g('otpDemoHint');
  String get otpExpiredError => _g('otpExpiredError');
  String get otpLockedError => _g('otpLockedError');
  String get resendOtpBtn => _g('resendOtpBtn');
  String otpResendWait(int s) => _g('otpResendWait', {'s': '$s'});
  String get otpSupportHint => _g('otpSupportHint');
  String get chooseRoleTitle => _g('chooseRoleTitle');
  String get chooseRoleSubtitle => _g('chooseRoleSubtitle');
  String get roleCustomerTitle => _g('roleCustomerTitle');
  String get roleCustomerSub => _g('roleCustomerSub');
  String get roleWorkerTitle => _g('roleWorkerTitle');
  String get roleWorkerSub => _g('roleWorkerSub');
  String get workerComingNext => _g('workerComingNext');

  String get homeGreeting => _g('homeGreeting');
  String get searchHint => _g('searchHint');
  String get categoriesTitle => _g('categoriesTitle');
  String get seeAllCategories => _g('seeAllCategories');
  String get recentWorkersTitle => _g('recentWorkersTitle');
  String get favouriteWorkersTitle => _g('favouriteWorkersTitle');
  String get noFavouritesYet => _g('noFavouritesYet');
  String get navHome => _g('navHome');
  String get navCategories => _g('navCategories');
  String get navProfile => _g('navProfile');
  String get toggleOfflineDemo => _g('toggleOfflineDemo');
  String get statusLive => _g('statusLive');

  String get allCategoriesTitle => _g('allCategoriesTitle');
  String get subcategorySearchHint => _g('subcategorySearchHint');
  String subcategoriesCount(int n) => _g('subcategoriesCount', {'n': '$n'});

  String get resultsTitle => _g('resultsTitle');
  String resultsCount(int n) => _g('resultsCount', {'n': '$n'});
  String get filterRadiusLabel => _g('filterRadiusLabel');
  String radiusKm(int km) => _g('radiusKm', {'km': '$km'});
  String get filterAvailableOnly => _g('filterAvailableOnly');
  String areaWidenedNotice(int km) => _g('areaWidenedNotice', {'km': '$km'});
  String get noResultsTitle => _g('noResultsTitle');
  String get noResultsSub => _g('noResultsSub');
  String get widenTo25Km => _g('widenTo25Km');
  String get notifyDemandSaved => _g('notifyDemandSaved');
  String get simulateError => _g('simulateError');

  String get workerProfileTitle => _g('workerProfileTitle');
  String get workerIdLabel => _g('workerIdLabel');
  String get servicesAndCharges => _g('servicesAndCharges');
  String get chargeOnInspection => _g('chargeOnInspection');
  String chargeStartingFrom(int amt) => _g('chargeStartingFrom', {'amt': '$amt'});
  String chargeFixed(int amt) => _g('chargeFixed', {'amt': '$amt'});
  String get aboutLabel => _g('aboutLabel');
  String get serviceAreasLabel => _g('serviceAreasLabel');
  String get workingHoursLabel => _g('workingHoursLabel');
  String get workPhotosLabel => _g('workPhotosLabel');
  String get callBtn => _g('callBtn');
  String get whatsappBtn => _g('whatsappBtn');
  String get favouriteAdd => _g('favouriteAdd');
  String get favouriteRemove => _g('favouriteRemove');
  String get shareBtn => _g('shareBtn');
  String get reportBtn => _g('reportBtn');
  String get noContactConsentNote => _g('noContactConsentNote');
  String get callingDialerMock => _g('callingDialerMock');
  String get whatsappOpeningMock => _g('whatsappOpeningMock');
  String get whatsappMissingFallback => _g('whatsappMissingFallback');
  String get shareCopiedMock => _g('shareCopiedMock');
  String get privacyHiddenNotice => _g('privacyHiddenNotice');

  String get reportTitle => _g('reportTitle');
  String get reportSubtitle => _g('reportSubtitle');
  String get reportDetailsLabel => _g('reportDetailsLabel');
  String get reportDetailsHint => _g('reportDetailsHint');
  String get reportOtherMinError => _g('reportOtherMinError');
  String reportSubmitted(String ticket) => _g('reportSubmitted', {'ticket': ticket});
  String get reasonFraud => _g('reasonFraud');
  String get reasonMisbehaviour => _g('reasonMisbehaviour');
  String get reasonOvercharging => _g('reasonOvercharging');
  String get reasonPoorWork => _g('reasonPoorWork');
  String get reasonWrongProfile => _g('reasonWrongProfile');
  String get reasonPrivacy => _g('reasonPrivacy');
  String get reasonOther => _g('reasonOther');

  String get profileTitle => _g('profileTitle');
  String get guestTitle => _g('guestTitle');
  String get guestSubtitle => _g('guestSubtitle');
  String get loginCta => _g('loginCta');
  String get editNameTitle => _g('editNameTitle');
  String get nameLabel => _g('nameLabel');
  String get myLocation => _g('myLocation');
  String get myFavourites => _g('myFavourites');
  String get languageSetting => _g('languageSetting');
  String get privacySettings => _g('privacySettings');
  String get supportHelp => _g('supportHelp');
  String get supportHours => _g('supportHours');
  String get withdrawConsent => _g('withdrawConsent');
  String get withdrawConsentConfirm => _g('withdrawConsentConfirm');
  String get consentWithdrawnMsg => _g('consentWithdrawnMsg');
  String get deleteAccount => _g('deleteAccount');
  String get deleteAccountWarning => _g('deleteAccountWarning');
  String get accountDeletedMsg => _g('accountDeletedMsg');
  String get logoutCurrent => _g('logoutCurrent');
  String get logoutAll => _g('logoutAll');
  String get loggedOutMsg => _g('loggedOutMsg');
  String get componentGalleryLink => _g('componentGalleryLink');

  String get locationPickerTitle => _g('locationPickerTitle');
  String get useGpsBtn => _g('useGpsBtn');
  String get searchByPin => _g('searchByPin');
  String get pinHint => _g('pinHint');
  String get pinInvalidError => _g('pinInvalidError');
  String get pinNotFound => _g('pinNotFound');
  String get pickManuallyTitle => _g('pickManuallyTitle');
  String get stateLabel => _g('stateLabel');
  String get districtLabel => _g('districtLabel');
  String get talukaLabel => _g('talukaLabel');
  String get villageLabel => _g('villageLabel');
  String get villageNotListed => _g('villageNotListed');
  String get villageRequestedMsg => _g('villageRequestedMsg');
  String get gpsSelectedMsg => _g('gpsSelectedMsg');

  static const Map<String, String> _en = {
    'splashTagline': 'Find trusted skilled workers near your village',
    'splashLoading': 'Checking your saved preferences…',
    'skip': 'Skip',
    'next': 'Next',
    'getStarted': 'Get started',
    'back': 'Back',
    'close': 'Close',
    'save': 'Save',
    'cancel': 'Cancel',
    'editBtn': 'Edit',
    'done': 'Done',
    'confirm': 'Confirm',
    'submit': 'Submit',
    'onboardFindTitle': 'Find workers nearby',
    'onboardFindBody': 'Pick a service and see electricians, plumbers, mechanics and more near your village.',
    'onboardCallTitle': 'Call or WhatsApp directly',
    'onboardCallBody': 'No waiting and no middlemen. Call or message the worker straight from the profile.',
    'onboardEarnTitle': 'Earn more as a local karagir',
    'onboardEarnBody': 'Create your free profile, get verified by our team, and receive calls from nearby customers.',
    'chooseLanguageTitle': 'Choose your language',
    'chooseLanguageSubtitle': 'You can change this anytime from your profile.',
    'continueBtn': 'Continue',
    'loginTitle': 'Sign in with mobile number',
    'loginSubtitle': 'Browsing is free. We verify your number with a 6-digit OTP.',
    'loginRequiredBanner': 'Please sign in once to call, message on WhatsApp, save favourites or report a profile.',
    'privacyNoticeLink': 'Read short privacy notice',
    'privacyNoticeTitle': 'Privacy Notice (DPDP — Summary)',
    'privacyNoticeBody': 'We collect only your mobile number, chosen language, optional name and approximate location to connect you with nearby workers. You can view, correct or delete your data and withdraw consent anytime from your profile. (Placeholder notice — final legal text pending counsel review.)',
    'consentCheckboxLabel': 'I have read the privacy notice and agree to share my mobile number for sign-in.',
    'consentRequiredError': 'Please tick the consent box before requesting an OTP.',
    'sendOtpBtn': 'Send OTP',
    'verifyOtpBtn': 'Verify & continue',
    'otpDemoHint': 'Demo OTP: 123456 (enter any other code to see remaining attempts)',
    'otpExpiredError': 'OTP expired. Please request a new code.',
    'otpLockedError': 'Too many wrong attempts. Please resend a new OTP.',
    'resendOtpBtn': 'Resend OTP',
    'otpResendWait': 'Resend OTP in {s}s',
    'otpSupportHint': 'Did not receive SMS? Helpline: +91 92268 60060',
    'chooseRoleTitle': 'How will you use Aapla Karagir?',
    'chooseRoleSubtitle': 'You can use the same mobile number for both roles.',
    'roleCustomerTitle': 'I need a worker',
    'roleCustomerSub': 'Find electricians, plumbers, mechanics and more near you.',
    'roleWorkerTitle': 'I am a worker',
    'roleWorkerSub': 'Register your skills and get direct calls from local customers.',
    'workerComingNext': 'Worker registration opens in Prompt 3 (Stage 3). Opening customer home for now.',
    'homeGreeting': 'What service do you need today?',
    'searchHint': 'Search electrician, light wala, plumber, village…',
    'categoriesTitle': 'Services',
    'seeAllCategories': 'See all',
    'recentWorkersTitle': 'Recently viewed',
    'favouriteWorkersTitle': 'Your favourites',
    'noFavouritesYet': 'Tap the heart on any worker profile to save them here.',
    'navHome': 'Home',
    'navCategories': 'Services',
    'navProfile': 'Profile',
    'toggleOfflineDemo': 'Offline mode preview',
    'statusLive': 'Live',
    'allCategoriesTitle': 'All services & subcategories',
    'subcategorySearchHint': 'Search service (e.g. fan, light wala, puncture)…',
    'subcategoriesCount': '{n} services',
    'resultsTitle': 'Nearby workers',
    'resultsCount': '{n} workers found',
    'filterRadiusLabel': 'Radius',
    'radiusKm': '{km} km',
    'filterAvailableOnly': 'Available only',
    'areaWidenedNotice': 'Fewer than 3 workers were nearby. Search area widened to {km} km.',
    'noResultsTitle': 'No workers match right now',
    'noResultsSub': 'Try widening the radius or turning off the Available-only filter.',
    'widenTo25Km': 'Search within 25 km',
    'notifyDemandSaved': 'Thanks! We noted demand for this service in your area.',
    'simulateError': 'Error state preview',
    'workerProfileTitle': 'Worker profile',
    'workerIdLabel': 'Worker ID',
    'servicesAndCharges': 'Services & charges',
    'chargeOnInspection': 'On inspection',
    'chargeStartingFrom': 'From ₹{amt}',
    'chargeFixed': '₹{amt} fixed',
    'aboutLabel': 'About',
    'serviceAreasLabel': 'Service areas',
    'workingHoursLabel': 'Working hours',
    'workPhotosLabel': 'Work photos',
    'callBtn': 'Call',
    'whatsappBtn': 'WhatsApp',
    'favouriteAdd': 'Save',
    'favouriteRemove': 'Saved',
    'shareBtn': 'Share',
    'reportBtn': 'Report',
    'noContactConsentNote': 'Direct call/WhatsApp is hidden because this worker has not enabled that consent.',
    'callingDialerMock': 'Opening phone dialer (demo): tel:+91… — no call permission needed.',
    'whatsappOpeningMock': 'Opening WhatsApp (demo): prefilled Aapla Karagir message.',
    'whatsappMissingFallback': 'WhatsApp is not installed on this device. Please use the Call button.',
    'shareCopiedMock': 'Profile link copied (demo): aaplakaragir.in/w/',
    'privacyHiddenNotice': 'For safety, full address, date of birth, gender and exact coordinates are never shown publicly.',
    'reportTitle': 'Report this profile',
    'reportSubtitle': 'Choose a reason. Our team reviews safety and privacy reports within 4 working hours.',
    'reportDetailsLabel': 'Details',
    'reportDetailsHint': 'Describe what happened (required for Other: min 20 characters)',
    'reportOtherMinError': 'Please enter at least 20 characters for "Other".',
    'reportSubmitted': 'Report submitted. Ticket: {ticket}',
    'reasonFraud': 'Fraud or scam',
    'reasonMisbehaviour': 'Misbehaviour',
    'reasonOvercharging': 'Overcharging',
    'reasonPoorWork': 'Poor work',
    'reasonWrongProfile': 'Wrong profile information',
    'reasonPrivacy': 'Privacy issue',
    'reasonOther': 'Other',
    'profileTitle': 'My profile',
    'guestTitle': 'Browsing as guest',
    'guestSubtitle': 'Sign in with OTP to save favourites, call workers and manage your data.',
    'loginCta': 'Sign in',
    'editNameTitle': 'Edit your name',
    'nameLabel': 'Full name',
    'myLocation': 'My location',
    'myFavourites': 'Favourite workers',
    'languageSetting': 'Language',
    'privacySettings': 'Privacy notice & data rights',
    'supportHelp': 'Help & support',
    'supportHours': '9:00 AM – 7:00 PM, Mon–Sat · +91 92268 60060',
    'withdrawConsent': 'Withdraw consent',
    'withdrawConsentConfirm': 'Withdrawing sign-in consent will sign you out and stop future data use. Continue?',
    'consentWithdrawnMsg': 'Consent withdrawn. You have been signed out.',
    'deleteAccount': 'Delete account',
    'deleteAccountWarning': 'Your profile will be hidden immediately and personal data erased within 30 days (except legally required logs).',
    'accountDeletedMsg': 'Account deletion scheduled (demo). Data hidden immediately.',
    'logoutCurrent': 'Logout (this device)',
    'logoutAll': 'Logout (all devices)',
    'loggedOutMsg': 'You have been logged out.',
    'componentGalleryLink': 'Design system component gallery',
    'locationPickerTitle': 'Select your location',
    'useGpsBtn': 'Use GPS location',
    'searchByPin': 'Find by 6-digit PIN',
    'pinHint': 'e.g. 431136',
    'pinInvalidError': 'Enter a valid 6-digit PIN (cannot start with 0).',
    'pinNotFound': 'No village matched that PIN in mock data. Try 431136, 431003, 431107, 422209, 422103, 413102 or 410502.',
    'pickManuallyTitle': 'Or select State → District → Taluka → Village',
    'stateLabel': 'State',
    'districtLabel': 'District',
    'talukaLabel': 'Taluka',
    'villageLabel': 'Village or City',
    'villageNotListed': 'My village is not listed',
    'villageRequestedMsg': 'Village request sent to admin (demo).',
    'gpsSelectedMsg': 'GPS location set to nearest village: Waluj (431136).',
  };

  static const Map<String, String> _mr = {
    'splashTagline': 'तुमच्या गावाजवळील विश्वसनीय कारागीर शोधा',
    'splashLoading': 'तुमची माहिती तपासत आहे…',
    'skip': 'वगळा',
    'next': 'पुढे',
    'getStarted': 'सुरू करा',
    'back': 'मागे',
    'close': 'बंद करा',
    'save': 'जतन करा',
    'cancel': 'रद्द करा',
    'editBtn': 'बदला',
    'done': 'पूर्ण',
    'confirm': 'निश्चित करा',
    'submit': 'पाठवा',
    'onboardFindTitle': 'जवळचे कारागीर शोधा',
    'onboardFindBody': 'सेवा निवडा आणि तुमच्या गावाजवळील इलेक्ट्रिशियन, प्लंबर, मेकॅनिक पहा.',
    'onboardCallTitle': 'थेट कॉल किंवा WhatsApp करा',
    'onboardCallBody': 'कोणताही मध्यस्थ नाही. प्रोफाइलवरून थेट कॉल किंवा मेसेज करा.',
    'onboardEarnTitle': 'कारागीर म्हणून अधिक काम मिळवा',
    'onboardEarnBody': 'मोफत प्रोफाइल तयार करा, पडताळणी पूर्ण करा आणि जवळच्या ग्राहकांचे थेट कॉल मिळवा.',
    'chooseLanguageTitle': 'तुमची भाषा निवडा',
    'chooseLanguageSubtitle': 'तुम्ही प्रोफाइलमधून कधीही भाषा बदलू शकता.',
    'continueBtn': 'पुढे जा',
    'loginTitle': 'मोबाईल क्रमांकाने लॉगिन करा',
    'loginSubtitle': 'ब्राउझिंग मोफत आहे. आम्ही ६ अंकी OTP ने तुमचा क्रमांक तपासतो.',
    'loginRequiredBanner': 'कॉल, WhatsApp, आवडते जतन करण्यासाठी किंवा तक्रार देण्यासाठी कृपया एकदा लॉगिन करा.',
    'privacyNoticeLink': 'संक्षिप्त गोपनीयता सूचना वाचा',
    'privacyNoticeTitle': 'गोपनीयता सूचना (DPDP — सारांश)',
    'privacyNoticeBody': 'जवळचे कारागीर दाखवण्यासाठी आम्ही फक्त तुमचा मोबाईल क्रमांक, भाषा, ऐच्छिक नाव आणि अंदाजे लोकेशन घेतो. तुम्ही प्रोफाइलमधून तुमची माहिती पाहू, बदलू, हटवू किंवा संमती मागे घेऊ शकता. (तात्पुरता मसुदा मजकूर — कायदेशीर तपासणी प्रलंबित.)',
    'consentCheckboxLabel': 'मी गोपनीयता सूचना वाचली आहे आणि लॉगिनसाठी माझा मोबाईल क्रमांक वापरण्यास संमती देतो/देते.',
    'consentRequiredError': 'OTP मागवण्यापूर्वी कृपया संमती चौकट निवडा.',
    'sendOtpBtn': 'OTP पाठवा',
    'verifyOtpBtn': 'तपासा आणि पुढे जा',
    'otpDemoHint': 'डेमो OTP: 123456 (उर्वरित प्रयत्न पाहण्यासाठी दुसरा क्रमांक टाका)',
    'otpExpiredError': 'OTP ची मुदत संपली आहे. कृपया नवीन OTP मागवा.',
    'otpLockedError': 'खूप चुकीचे प्रयत्न झाले. कृपया नवीन OTP मागवा.',
    'resendOtpBtn': 'पुन्हा OTP पाठवा',
    'otpResendWait': '{s} सेकंदात पुन्हा OTP पाठवा',
    'otpSupportHint': 'SMS आला नाही का? हेल्पलाइन: +91 92268 60060',
    'chooseRoleTitle': 'तुम्ही आपला कारागीर कसे वापरणार आहात?',
    'chooseRoleSubtitle': 'एकाच मोबाईल क्रमांकावर दोन्ही भूमिका वापरता येतात.',
    'roleCustomerTitle': 'मला कारागीर हवा आहे',
    'roleCustomerSub': 'जवळचे इलेक्ट्रिशियन, प्लंबर, मेकॅनिक शोधा.',
    'roleWorkerTitle': 'मी कारागीर आहे',
    'roleWorkerSub': 'तुमची कौशल्ये नोंदवा आणि ग्राहकांचे थेट कॉल मिळवा.',
    'workerComingNext': 'कारागीर नोंदणी टप्पा ३ (Prompt 3) मध्ये जोडली जाईल. आत्ता ग्राहक होम स्क्रीन उघडत आहे.',
    'homeGreeting': 'आज तुम्हाला कोणती सेवा हवी आहे?',
    'searchHint': 'इलेक्ट्रिशियन, लाईट वाला, प्लंबर, गाव शोधा…',
    'categoriesTitle': 'सेवा',
    'seeAllCategories': 'सर्व पहा',
    'recentWorkersTitle': 'नुकतेच पाहिलेले',
    'favouriteWorkersTitle': 'तुमचे आवडते कारागीर',
    'noFavouritesYet': 'येथे जतन करण्यासाठी कोणत्याही कारागीर प्रोफाइलवर आवडते चिन्ह दाबा.',
    'navHome': 'होम',
    'navCategories': 'सेवा',
    'navProfile': 'प्रोफाइल',
    'toggleOfflineDemo': 'ऑफलाइन मोड पूर्वदृश्य',
    'statusLive': 'लाईव्ह',
    'allCategoriesTitle': 'सर्व सेवा व उपसेवा',
    'subcategorySearchHint': 'सेवा शोधा (उदा. पंखा, लाईट वाला, पंक्चर)…',
    'subcategoriesCount': '{n} सेवा',
    'resultsTitle': 'जवळचे कारागीर',
    'resultsCount': '{n} कारागीर सापडले',
    'filterRadiusLabel': 'अंतर',
    'radiusKm': '{km} कि.मी.',
    'filterAvailableOnly': 'फक्त उपलब्ध',
    'areaWidenedNotice': 'जवळ ३ पेक्षा कमी कारागीर होते. शोध क्षेत्र {km} कि.मी. पर्यंत वाढवले आहे.',
    'noResultsTitle': 'सध्या कोणीही कारागीर सापडला नाही',
    'noResultsSub': 'अंतर वाढवून पहा किंवा "फक्त उपलब्ध" फिल्टर बंद करा.',
    'widenTo25Km': '२५ कि.मी. मध्ये शोधा',
    'notifyDemandSaved': 'धन्यवाद! तुमच्या भागातील या सेवेची मागणी नोंदवली आहे.',
    'simulateError': 'त्रुटी स्थिती पूर्वदृश्य',
    'workerProfileTitle': 'कारागीर प्रोफाइल',
    'workerIdLabel': 'कारागीर आयडी',
    'servicesAndCharges': 'सेवा व शुल्क',
    'chargeOnInspection': 'तपासणीनंतर शुल्क',
    'chargeStartingFrom': '₹{amt} पासून',
    'chargeFixed': '₹{amt} निश्चित',
    'aboutLabel': 'माहिती',
    'serviceAreasLabel': 'सेवा क्षेत्रे',
    'workingHoursLabel': 'कामाची वेळ',
    'workPhotosLabel': 'कामाचे फोटो',
    'callBtn': 'कॉल करा',
    'whatsappBtn': 'WhatsApp',
    'favouriteAdd': 'जतन करा',
    'favouriteRemove': 'जतन केले',
    'shareBtn': 'शेअर करा',
    'reportBtn': 'तक्रार',
    'noContactConsentNote': 'या कारागीराने संबंधित संमती दिलेली नसल्याने कॉल/WhatsApp बटण लपवले आहे.',
    'callingDialerMock': 'फोन डायलर उघडत आहे (डेमो): कॉल परवानगी आवश्यक नाही.',
    'whatsappOpeningMock': 'WhatsApp उघडत आहे (डेमो): पूर्वलिखित आपला कारागीर संदेश.',
    'whatsappMissingFallback': 'या फोनवर WhatsApp उपलब्ध नाही. कृपया कॉल बटण वापरा.',
    'shareCopiedMock': 'प्रोफाइल लिंक कॉपी झाली (डेमो): aaplakaragir.in/w/',
    'privacyHiddenNotice': 'सुरक्षेसाठी पूर्ण पत्ता, जन्मतारीख, लिंग आणि अचूक लोकेशन कधीही सार्वजनिक केले जात नाही.',
    'reportTitle': 'या प्रोफाइलची तक्रार करा',
    'reportSubtitle': 'कारण निवडा. सुरक्षा आणि गोपनीयता तक्रारी ४ कामकाजाच्या तासांत तपासल्या जातात.',
    'reportDetailsLabel': 'तपशील',
    'reportDetailsHint': 'काय घडले ते लिहा (इतर साठी किमान २० अक्षरे)',
    'reportOtherMinError': '"इतर" साठी कृपया किमान २० अक्षरे लिहा.',
    'reportSubmitted': 'तक्रार नोंदवली गेली. तिकीट क्र.: {ticket}',
    'reasonFraud': 'फसवणूक',
    'reasonMisbehaviour': 'गैरवर्तणूक',
    'reasonOvercharging': 'जास्त शुल्क आकारणे',
    'reasonPoorWork': 'खराब काम',
    'reasonWrongProfile': 'चुकीची प्रोफाइल माहिती',
    'reasonPrivacy': 'गोपनीयतेचा प्रश्न',
    'reasonOther': 'इतर',
    'profileTitle': 'माझे प्रोफाइल',
    'guestTitle': 'पाहुणा म्हणून पाहत आहात',
    'guestSubtitle': 'आवडते जतन करण्यासाठी, कॉल करण्यासाठी आणि माहिती व्यवस्थापनासाठी लॉगिन करा.',
    'loginCta': 'लॉगिन करा',
    'editNameTitle': 'तुमचे नाव बदला',
    'nameLabel': 'पूर्ण नाव',
    'myLocation': 'माझे ठिकाण',
    'myFavourites': 'आवडते कारागीर',
    'languageSetting': 'भाषा',
    'privacySettings': 'गोपनीयता सूचना व डेटा अधिकार',
    'supportHelp': 'मदत व सपोर्ट',
    'supportHours': 'सकाळी ९:०० – संध्या ७:००, सोम–शनि · +91 92268 60060',
    'withdrawConsent': 'संमती मागे घ्या',
    'withdrawConsentConfirm': 'संमती मागे घेतल्यास तुम्ही लॉगआउट व्हाल आणि पुढील डेटा वापर थांबेल. पुढे जायचे का?',
    'consentWithdrawnMsg': 'संमती मागे घेतली गेली. तुम्ही लॉगआउट झाला आहात.',
    'deleteAccount': 'खाते हटवा',
    'deleteAccountWarning': 'तुमचे प्रोफाइल त्वरित लपवले जाईल आणि वैयक्तिक डेटा ३० दिवसांत हटवला जाईल.',
    'accountDeletedMsg': 'खाते हटवण्याची विनंती नोंदवली (डेमो). डेटा त्वरित लपवला.',
    'logoutCurrent': 'लॉगआउट (हा फोन)',
    'logoutAll': 'लॉगआउट (सर्व डिव्हाइसेस)',
    'loggedOutMsg': 'तुम्ही यशस्वीपणे लॉगआउट झाला आहात.',
    'componentGalleryLink': 'डिझाइन सिस्टम घटक गॅलरी',
    'locationPickerTitle': 'तुमचे ठिकाण निवडा',
    'useGpsBtn': 'GPS लोकेशन वापरा',
    'searchByPin': '६ अंकी पिन कोडने शोधा',
    'pinHint': 'उदा. 431136',
    'pinInvalidError': 'वैध ६ अंकी पिन कोड टाका (० ने सुरू होऊ शकत नाही).',
    'pinNotFound': 'डेमो डेटामध्ये हा पिन सापडला नाही. 431136, 431003, 431107, 422209, 422103, 413102 किंवा 410502 वापरून पहा.',
    'pickManuallyTitle': 'किंवा राज्य → जिल्हा → तालुका → गाव निवडा',
    'stateLabel': 'राज्य',
    'districtLabel': 'जिल्हा',
    'talukaLabel': 'तालुका',
    'villageLabel': 'गाव किंवा शहर',
    'villageNotListed': 'माझे गाव यादीत नाही',
    'villageRequestedMsg': 'गावाची विनंती अ‍ॅडमिनकडे पाठवली (डेमो).',
    'gpsSelectedMsg': 'GPS नुसार जवळचे गाव निवडले: वाळूज (431136).',
  };

  static const Map<String, String> _hi = {
    'splashTagline': 'अपने गांव के पास भरोसेमंद कारीगर खोजें',
    'splashLoading': 'आपकी पसंद जांची जा रही है…',
    'skip': 'छोड़ें',
    'next': 'आगे',
    'getStarted': 'शुरू करें',
    'back': 'पीछे',
    'close': 'बंद करें',
    'save': 'सहेजें',
    'cancel': 'रद्द करें',
    'editBtn': 'बदलें',
    'done': 'पूर्ण',
    'confirm': 'पुष्टि करें',
    'submit': 'जमा करें',
    'onboardFindTitle': 'आस-पास कारीगर खोजें',
    'onboardFindBody': 'सेवा चुनें और अपने गांव के पास इलेक्ट्रीशियन, प्लंबर, मैकेनिक देखें।',
    'onboardCallTitle': 'सीधे कॉल या WhatsApp करें',
    'onboardCallBody': 'कोई बिचौलिया नहीं। प्रोफ़ाइल से सीधे कॉल या संदेश भेजें।',
    'onboardEarnTitle': 'कारीगर के रूप में अधिक काम पाएं',
    'onboardEarnBody': 'निःशुल्क प्रोफ़ाइल बनाएं, सत्यापन पूरा करें और स्थानीय ग्राहकों से सीधे कॉल पाएं।',
    'chooseLanguageTitle': 'अपनी भाषा चुनें',
    'chooseLanguageSubtitle': 'आप प्रोफ़ाइल से कभी भी भाषा बदल सकते हैं।',
    'continueBtn': 'आगे बढ़ें',
    'loginTitle': 'मोबाइल नंबर से लॉगिन करें',
    'loginSubtitle': 'ब्राउज़िंग निःशुल्क है। हम 6 अंकों के OTP से आपका नंबर सत्यापित करते हैं।',
    'loginRequiredBanner': 'कॉल, WhatsApp, पसंदीदा सहेजने या रिपोर्ट करने के लिए कृपया एक बार लॉगिन करें।',
    'privacyNoticeLink': 'संक्षिप्त गोपनीयता सूचना पढ़ें',
    'privacyNoticeTitle': 'गोपनीयता सूचना (DPDP — सारांश)',
    'privacyNoticeBody': 'आस-पास के कारीगर दिखाने के लिए हम केवल आपका मोबाइल नंबर, भाषा, वैकल्पिक नाम और अनुमानित स्थान लेते हैं। आप प्रोफ़ाइल से अपना डेटा देख, बदल, हटा सकते हैं या सहमति वापस ले सकते हैं। (अस्थायी ड्राफ्ट पाठ — कानूनी समीक्षा लंबित।)',
    'consentCheckboxLabel': 'मैंने गोपनीयता सूचना पढ़ ली है और लॉगिन के लिए अपना मोबाइल नंबर उपयोग करने की सहमति देता/देती हूँ।',
    'consentRequiredError': 'OTP भेजने से पहले कृपया सहमति बॉक्स चुनें।',
    'sendOtpBtn': 'OTP भेजें',
    'verifyOtpBtn': 'सत्यापित करें और आगे बढ़ें',
    'otpDemoHint': 'डेमो OTP: 123456 (शेष प्रयास देखने के लिए कोई अन्य कोड दर्ज करें)',
    'otpExpiredError': 'OTP समाप्त हो गया है। कृपया नया कोड मांगें।',
    'otpLockedError': 'अधिक गलत प्रयास हो गए। कृपया नया OTP भेजें।',
    'resendOtpBtn': 'OTP फिर भेजें',
    'otpResendWait': '{s} सेकंड में OTP फिर भेजें',
    'otpSupportHint': 'SMS नहीं मिला? हेल्पलाइन: +91 92268 60060',
    'chooseRoleTitle': 'आप आपला कारागीर का उपयोग कैसे करेंगे?',
    'chooseRoleSubtitle': 'एक ही मोबाइल नंबर से दोनों भूमिकाएं उपयोग की जा सकती हैं।',
    'roleCustomerTitle': 'मुझे कारीगर चाहिए',
    'roleCustomerSub': 'अपने पास इलेक्ट्रीशियन, प्लंबर, मैकेनिक खोजें।',
    'roleWorkerTitle': 'मैं कारीगर हूँ',
    'roleWorkerSub': 'अपना कौशल दर्ज करें और ग्राहकों से सीधे कॉल पाएं।',
    'workerComingNext': 'कारीगर पंजीकरण चरण 3 (Prompt 3) में जोड़ा जाएगा। अभी ग्राहक होम खुल रहा है।',
    'homeGreeting': 'आज आपको कौन सी सेवा चाहिए?',
    'searchHint': 'इलेक्ट्रीशियन, लाईट वाला, प्लंबर, गांव खोजें…',
    'categoriesTitle': 'सेवाएं',
    'seeAllCategories': 'सभी देखें',
    'recentWorkersTitle': 'हाल ही में देखे गए',
    'favouriteWorkersTitle': 'आपके पसंदीदा कारीगर',
    'noFavouritesYet': 'यहाँ सहेजने के लिए किसी कारीगर प्रोफ़ाइल पर पसंदीदा बटन दबाएं।',
    'navHome': 'होम',
    'navCategories': 'सेवाएं',
    'navProfile': 'प्रोफ़ाइल',
    'toggleOfflineDemo': 'ऑफ़लाइन मोड पूर्वावलोकन',
    'statusLive': 'लाइव',
    'allCategoriesTitle': 'सभी सेवाएं और उपसेवाएं',
    'subcategorySearchHint': 'सेवा खोजें (जैसे पंखा, लाईट वाला, पंक्चर)…',
    'subcategoriesCount': '{n} सेवाएं',
    'resultsTitle': 'आस-पास के कारीगर',
    'resultsCount': '{n} कारीगर मिले',
    'filterRadiusLabel': 'दूरी',
    'radiusKm': '{km} कि.मी.',
    'filterAvailableOnly': 'केवल उपलब्ध',
    'areaWidenedNotice': 'पास में 3 से कम कारीगर थे। खोज क्षेत्र {km} कि.मी. तक बढ़ाया गया है।',
    'noResultsTitle': 'अभी कोई कारीगर नहीं मिला',
    'noResultsSub': 'दूरी बढ़ाएं या "केवल उपलब्ध" फ़िल्टर बंद करें।',
    'widenTo25Km': '25 कि.मी. में खोजें',
    'notifyDemandSaved': 'धन्यवाद! आपके क्षेत्र में इस सेवा की मांग दर्ज कर ली गई है।',
    'simulateError': 'त्रुटि स्थिति पूर्वावलोकन',
    'workerProfileTitle': 'कारीगर प्रोफ़ाइल',
    'workerIdLabel': 'कारीगर आईडी',
    'servicesAndCharges': 'सेवाएं और शुल्क',
    'chargeOnInspection': 'जांच के बाद',
    'chargeStartingFrom': '₹{amt} से',
    'chargeFixed': '₹{amt} निश्चित',
    'aboutLabel': 'परिचय',
    'serviceAreasLabel': 'सेवा क्षेत्र',
    'workingHoursLabel': 'कार्य समय',
    'workPhotosLabel': 'काम की फ़ोटो',
    'callBtn': 'कॉल करें',
    'whatsappBtn': 'WhatsApp',
    'favouriteAdd': 'सहेजें',
    'favouriteRemove': 'सहेजा गया',
    'shareBtn': 'शेयर करें',
    'reportBtn': 'रिपोर्ट',
    'noContactConsentNote': 'इस कारीगर ने यह सहमति नहीं दी है इसलिए कॉल/WhatsApp बटन छिपा है।',
    'callingDialerMock': 'फ़ोन डायलर खुल रहा है (डेमो): कॉल अनुमति की ज़रूरत नहीं।',
    'whatsappOpeningMock': 'WhatsApp खुल रहा है (डेमो): पहले से लिखा संदेश।',
    'whatsappMissingFallback': 'इस डिवाइस पर WhatsApp नहीं है। कृपया कॉल बटन उपयोग करें।',
    'shareCopiedMock': 'प्रोफ़ाइल लिंक कॉपी हुआ (डेमो): aaplakaragir.in/w/',
    'privacyHiddenNotice': 'सुरक्षा के लिए पूरा पता, जन्मतिथि, लिंग और सटीक स्थान कभी सार्वजनिक नहीं दिखाया जाता।',
    'reportTitle': 'इस प्रोफ़ाइल की रिपोर्ट करें',
    'reportSubtitle': 'कारण चुनें। सुरक्षा और गोपनीयता रिपोर्ट की समीक्षा 4 कार्य घंटों में की जाती है।',
    'reportDetailsLabel': 'विवरण',
    'reportDetailsHint': 'क्या हुआ बताएं (अन्य के लिए न्यूनतम 20 अक्षर)',
    'reportOtherMinError': '"अन्य" के लिए कृपया कम से कम 20 अक्षर लिखें।',
    'reportSubmitted': 'रिपोर्ट दर्ज हो गई। टिकट क्र.: {ticket}',
    'reasonFraud': 'धोखाधड़ी',
    'reasonMisbehaviour': 'दुर्व्यवहार',
    'reasonOvercharging': 'अधिक शुल्क',
    'reasonPoorWork': 'खराब काम',
    'reasonWrongProfile': 'गलत प्रोफ़ाइल जानकारी',
    'reasonPrivacy': 'गोपनीयता समस्या',
    'reasonOther': 'अन्य',
    'profileTitle': 'मेरी प्रोफ़ाइल',
    'guestTitle': 'अतिथि के रूप में देख रहे हैं',
    'guestSubtitle': 'पसंदीदा सहेजने, कॉल करने और डेटा प्रबंधन के लिए लॉगिन करें।',
    'loginCta': 'लॉगिन करें',
    'editNameTitle': 'अपना नाम बदलें',
    'nameLabel': 'पूरा नाम',
    'myLocation': 'मेरा स्थान',
    'myFavourites': 'पसंदीदा कारीगर',
    'languageSetting': 'भाषा',
    'privacySettings': 'गोपनीयता सूचना और डेटा अधिकार',
    'supportHelp': 'सहायता और सपोर्ट',
    'supportHours': 'सुबह 9:00 – शाम 7:00, सोम–शनि · +91 92268 60060',
    'withdrawConsent': 'सहमति वापस लें',
    'withdrawConsentConfirm': 'सहमति वापस लेने पर आप लॉगआउट हो जाएंगे और आगे डेटा उपयोग बंद हो जाएगा। जारी रखें?',
    'consentWithdrawnMsg': 'सहमति वापस ले ली गई। आप लॉगआउट हो चुके हैं।',
    'deleteAccount': 'खाता हटाएं',
    'deleteAccountWarning': 'आपकी प्रोफ़ाइल तुरंत छिप जाएगी और व्यक्तिगत डेटा 30 दिनों के भीतर हटा दिया जाएगा।',
    'accountDeletedMsg': 'खाता हटाने का अनुरोध दर्ज हुआ (डेमो)।',
    'logoutCurrent': 'लॉगआउट (यह डिवाइस)',
    'logoutAll': 'लॉगआउट (सभी डिवाइस)',
    'loggedOutMsg': 'आप लॉगआउट हो चुके हैं।',
    'componentGalleryLink': 'डिज़ाइन सिस्टम घटक गैलरी',
    'locationPickerTitle': 'अपना स्थान चुनें',
    'useGpsBtn': 'GPS लोकेशन उपयोग करें',
    'searchByPin': '6 अंकों के पिन से खोजें',
    'pinHint': 'जैसे 431136',
    'pinInvalidError': 'मान्य 6 अंकों का पिन दर्ज करें (0 से शुरू नहीं)।',
    'pinNotFound': 'डेमो डेटा में यह पिन नहीं मिला। 431136, 431003, 431107, 422209, 422103, 413102 या 410502 आज़माएं।',
    'pickManuallyTitle': 'या राज्य → जिला → तालुका → गांव चुनें',
    'stateLabel': 'राज्य',
    'districtLabel': 'जिला',
    'talukaLabel': 'तालुका',
    'villageLabel': 'गांव या शहर',
    'villageNotListed': 'मेरा गांव सूची में नहीं है',
    'villageRequestedMsg': 'गांव का अनुरोध एडमिन को भेजा गया (डेमो)।',
    'gpsSelectedMsg': 'GPS अनुसार नज़दीकी गांव चुना गया: वालूज (431136)।',
  };
}
