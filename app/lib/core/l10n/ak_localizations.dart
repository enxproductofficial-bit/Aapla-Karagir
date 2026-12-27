import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Multilingual strings delegate supporting Marathi (default), Hindi, and English.
/// Mirrors `lib/l10n/app_{mr,hi,en}.arb` verbatim and falls back to English
/// for any missing key (per NFR-011).
class AkLocalizations {
  AkLocalizations(this.locale);

  final Locale locale;

  static const List<Locale> supportedLocales = <Locale>[
    Locale('mr'),
    Locale('hi'),
    Locale('en'),
  ];

  static const LocalizationsDelegate<AkLocalizations> delegate =
      _AkLocalizationsDelegate();

  static AkLocalizations of(BuildContext context) {
    final instance =
        Localizations.of<AkLocalizations>(context, AkLocalizations);
    assert(instance != null, 'AkLocalizations not found in widget tree');
    return instance!;
  }

  Map<String, String> get _table {
    switch (locale.languageCode) {
      case 'mr':
        return _mr;
      case 'hi':
        return _hi;
      default:
        return _en;
    }
  }

  String _get(String key, [Map<String, String> params = const {}]) {
    var value = _table[key] ?? _en[key] ?? key;
    for (final entry in params.entries) {
      value = value.replaceAll('{${entry.key}}', entry.value);
    }
    return value;
  }

  String byKey(String key) => _get(key);

  String get appName => _get('appName');
  String get galleryTitle => _get('galleryTitle');
  String get gallerySubtitle => _get('gallerySubtitle');
  String get languageLabel => _get('languageLabel');
  String get langMr => _get('langMr');
  String get langHi => _get('langHi');
  String get langEn => _get('langEn');
  String get accessibilityPreview => _get('accessibilityPreview');
  String get scale200Toggle => _get('scale200Toggle');
  String get width320Toggle => _get('width320Toggle');
  String get sectionColors => _get('sectionColors');
  String get sectionTypography => _get('sectionTypography');
  String get sectionButtons => _get('sectionButtons');
  String get sectionInputs => _get('sectionInputs');
  String get sectionCategories => _get('sectionCategories');
  String get sectionWorkerCard => _get('sectionWorkerCard');
  String get sectionStatusChips => _get('sectionStatusChips');
  String get sectionStepBar => _get('sectionStepBar');
  String get sectionPermissionPrimer => _get('sectionPermissionPrimer');
  String get sectionStates => _get('sectionStates');
  String get primaryAction => _get('primaryAction');
  String get secondaryAction => _get('secondaryAction');
  String get accentAction => _get('accentAction');
  String get destructiveAction => _get('destructiveAction');
  String get loadingAction => _get('loadingAction');
  String get disabledAction => _get('disabledAction');
  String get mobileLabel => _get('mobileLabel');
  String get mobileHint => _get('mobileHint');
  String get mobileHelper => _get('mobileHelper');
  String get mobileError => _get('mobileError');
  String get otpLabel => _get('otpLabel');
  String otpErrorAttempts(int count) =>
      _get('otpErrorAttempts', {'count': '$count'});
  String otpResendIn(int seconds) =>
      _get('otpResendIn', {'seconds': '$seconds'});
  String get available => _get('available');
  String get notAvailable => _get('notAvailable');
  String distanceAboutKm(String km) => _get('distanceAboutKm', {'km': km});
  String visitingChargeAmount(String amount) =>
      _get('visitingChargeAmount', {'amount': amount});
  String get visitingChargeFree => _get('visitingChargeFree');
  String experienceYears(int years) =>
      _get('experienceYears', {'years': '$years'});
  String get callButton => _get('callButton');
  String get whatsappButton => _get('whatsappButton');
  String get viewProfile => _get('viewProfile');
  String get badgeNone => _get('badgeNone');
  String get badgePhoneVerified => _get('badgePhoneVerified');
  String get badgeIdChecked => _get('badgeIdChecked');
  String get badgeDisclaimer => _get('badgeDisclaimer');
  String get changeLocation => _get('changeLocation');
  String stepProgressLabel(int current, int total) =>
      _get('stepProgressLabel', {'current': '$current', 'total': '$total'});
  String get draftSaved => _get('draftSaved');
  String get statusDraft => _get('statusDraft');
  String get statusPending => _get('statusPending');
  String get statusChangesRequested => _get('statusChangesRequested');
  String get statusApproved => _get('statusApproved');
  String get statusRejected => _get('statusRejected');
  String get statusPaused => _get('statusPaused');
  String get statusSuspended => _get('statusSuspended');
  String get stateSkeleton => _get('stateSkeleton');
  String get stateEmpty => _get('stateEmpty');
  String get stateError => _get('stateError');
  String get stateOffline => _get('stateOffline');
  String get emptyTitle => _get('emptyTitle');
  String get emptySubtitle => _get('emptySubtitle');
  String get emptyCta => _get('emptyCta');
  String get errorTitle => _get('errorTitle');
  String get errorSubtitle => _get('errorSubtitle');
  String get retryButton => _get('retryButton');
  String get offlineBanner => _get('offlineBanner');
  String get locationPrimerTitle => _get('locationPrimerTitle');
  String get locationPrimerBody => _get('locationPrimerBody');
  String get locationPrimerAllow => _get('locationPrimerAllow');
  String get cameraPrimerTitle => _get('cameraPrimerTitle');
  String get cameraPrimerBody => _get('cameraPrimerBody');
  String get cameraPrimerAllow => _get('cameraPrimerAllow');
  String get notNow => _get('notNow');
  String get sampleWorkerName => _get('sampleWorkerName');
  String get sampleWorkerService => _get('sampleWorkerService');
  String get sampleWorkerVillage => _get('sampleWorkerVillage');
  String get sampleLocationLabel => _get('sampleLocationLabel');
  String get bodySampleText => _get('bodySampleText');
  String get mainActionHint => _get('mainActionHint');
  String get colorPrimary => _get('colorPrimary');
  String get colorAccent => _get('colorAccent');
  String get colorSuccess => _get('colorSuccess');
  String get colorError => _get('colorError');
  String get colorBackground => _get('colorBackground');
  String get colorSurface => _get('colorSurface');
  String get colorWarning => _get('colorWarning');

  static const Map<String, String> _en = {
    'appName': 'Aapla Karagir',
    'galleryTitle': 'Component Gallery',
    'gallerySubtitle': 'Phase 1 (MVP) Design System — UI Preview',
    'languageLabel': 'Language',
    'langMr': 'मराठी',
    'langHi': 'हिन्दी',
    'langEn': 'English',
    'accessibilityPreview': 'Accessibility Preview',
    'scale200Toggle': '200% text scale',
    'width320Toggle': '320dp width frame',
    'sectionColors': '1. Colour Tokens',
    'sectionTypography': '2. Typography (Noto Sans)',
    'sectionButtons': '3. Buttons (min 48dp target)',
    'sectionInputs': '4. Text Field & OTP Boxes',
    'sectionCategories': '5. Category Tiles (min 96dp)',
    'sectionWorkerCard': '6. Worker Card & Badges',
    'sectionStatusChips': '7. Profile Lifecycle States',
    'sectionStepBar': '8. Step Progress Bar',
    'sectionPermissionPrimer': '9. Just-in-Time Permission Primer',
    'sectionStates': '10. List States',
    'primaryAction': 'Continue',
    'secondaryAction': 'Change location',
    'accentAction': 'Call worker',
    'destructiveAction': 'Delete account',
    'loadingAction': 'Saving draft…',
    'disabledAction': 'Not available',
    'mobileLabel': 'Mobile number',
    'mobileHint': 'Enter 10-digit number (starts 6–9)',
    'mobileHelper': 'You can use voice typing on your keyboard.',
    'mobileError': 'Enter a valid 10-digit mobile number starting with 6 to 9.',
    'otpLabel': '6-digit OTP',
    'otpErrorAttempts': 'Wrong OTP. {count} attempts left.',
    'otpResendIn': 'Resend OTP in {seconds}s',
    'catElectrical': 'Electrical',
    'catPlumbing': 'Plumbing',
    'catPainting': 'Painting',
    'catCarpentry': 'Carpentry',
    'catVehicle': 'Vehicle',
    'catOther': 'Other',
    'available': 'Available',
    'notAvailable': 'Not available',
    'distanceAboutKm': 'About {km} km',
    'visitingChargeAmount': 'Visit: ₹{amount}',
    'visitingChargeFree': 'Visit: Free',
    'experienceYears': '{years} yrs exp.',
    'callButton': 'Call',
    'whatsappButton': 'WhatsApp',
    'viewProfile': 'View profile',
    'badgeNone': 'Unverified',
    'badgePhoneVerified': 'Phone verified',
    'badgeIdChecked': 'ID checked',
    'badgeDisclaimer':
        'Badge confirms identity checks only, not quality of work.',
    'changeLocation': 'Change',
    'stepProgressLabel': 'Step {current} of {total}',
    'draftSaved': 'Draft saved',
    'statusDraft': 'Draft',
    'statusPending': 'Pending review',
    'statusChangesRequested': 'Changes requested',
    'statusApproved': 'Approved',
    'statusRejected': 'Rejected',
    'statusPaused': 'Paused',
    'statusSuspended': 'Suspended',
    'stateSkeleton': 'Skeleton',
    'stateEmpty': 'Empty',
    'stateError': 'Error',
    'stateOffline': 'Offline',
    'emptyTitle': 'No workers found nearby',
    'emptySubtitle': 'Try increasing the search radius or picking another village.',
    'emptyCta': 'Widen search area',
    'errorTitle': 'Could not load workers',
    'errorSubtitle': 'Your network looks weak. Please try again.',
    'retryButton': 'Retry',
    'offlineBanner': 'You are offline. Showing saved categories.',
    'locationPrimerTitle': 'Why we need your location',
    'locationPrimerBody':
        'We use your approximate location only to show nearby workers. You can also enter a PIN code or choose a village.',
    'locationPrimerAllow': 'Allow location',
    'cameraPrimerTitle': 'Why we need the camera',
    'cameraPrimerBody':
        'Use the camera to add your profile photo or work photos. You can also pick from your gallery.',
    'cameraPrimerAllow': 'Open camera',
    'notNow': 'Not now',
    'sampleWorkerName': 'Ramesh Pawar',
    'sampleWorkerService': 'Electrician',
    'sampleWorkerVillage': 'Waluj, Chh. Sambhajinagar',
    'sampleLocationLabel': 'Waluj (431136)',
    'bodySampleText':
        'Find trusted local electricians, plumbers, mechanics and more near your village in minutes.',
    'mainActionHint': 'Sticky bottom primary action (one per screen)',
    'colorPrimary': 'Primary',
    'colorAccent': 'Accent (dark text)',
    'colorSuccess': 'Success',
    'colorError': 'Error',
    'colorBackground': 'Background',
    'colorSurface': 'Surface',
    'colorWarning': 'Warning',
  };

  static const Map<String, String> _mr = {
    'appName': 'आपला कारागीर',
    'galleryTitle': 'घटक गॅलरी',
    'gallerySubtitle': 'टप्पा १ (MVP) डिझाइन प्रणाली — UI पूर्वदृश्य',
    'languageLabel': 'भाषा',
    'langMr': 'मराठी',
    'langHi': 'हिन्दी',
    'langEn': 'English',
    'accessibilityPreview': 'सुलभता पूर्वदृश्य',
    'scale200Toggle': '२००% मजकूर आकार',
    'width320Toggle': '320dp रुंदी चौकट',
    'sectionColors': '१. रंग टोकन्स',
    'sectionTypography': '२. अक्षरशैली (Noto Sans Devanagari)',
    'sectionButtons': '३. बटणे (किमान 48dp)',
    'sectionInputs': '४. मजकूर फील्ड व OTP बॉक्स',
    'sectionCategories': '५. सेवा वर्ग टाइल्स (किमान 96dp)',
    'sectionWorkerCard': '६. कारागीर कार्ड व बॅज',
    'sectionStatusChips': '७. प्रोफाइल स्थिती',
    'sectionStepBar': '८. टप्पा प्रगती पट्टी',
    'sectionPermissionPrimer': '९. परवानगी सूचना',
    'sectionStates': '१०. यादी स्थिती',
    'primaryAction': 'पुढे जा',
    'secondaryAction': 'ठिकाण बदला',
    'accentAction': 'कारागीराला कॉल करा',
    'destructiveAction': 'खाते हटवा',
    'loadingAction': 'मसुदा जतन होत आहे…',
    'disabledAction': 'उपलब्ध नाही',
    'mobileLabel': 'मोबाईल क्रमांक',
    'mobileHint': '१० अंकी क्रमांक (६ ते ९ ने सुरू)',
    'mobileHelper': 'तुम्ही कीबोर्डवर व्हॉइस टायपिंग वापरू शकता.',
    'mobileError': '६ ते ९ ने सुरू होणारा वैध १० अंकी मोबाईल क्रमांक टाका.',
    'otpLabel': '६ अंकी OTP',
    'otpErrorAttempts': 'चुकीचा OTP. {count} प्रयत्न शिल्लक.',
    'otpResendIn': '{seconds} सेकंदात पुन्हा OTP पाठवा',
    'catElectrical': 'इलेक्ट्रिकल',
    'catPlumbing': 'प्लंबिंग',
    'catPainting': 'रंगकाम',
    'catCarpentry': 'सुतारकाम',
    'catVehicle': 'वाहन सेवा',
    'catOther': 'इतर सेवा',
    'available': 'उपलब्ध',
    'notAvailable': 'उपलब्ध नाही',
    'distanceAboutKm': 'सुमारे {km} कि.मी.',
    'visitingChargeAmount': 'भेट शुल्क: ₹{amount}',
    'visitingChargeFree': 'भेट शुल्क: मोफत',
    'experienceYears': '{years} वर्षे अनुभव',
    'callButton': 'कॉल करा',
    'whatsappButton': 'WhatsApp',
    'viewProfile': 'प्रोफाइल पहा',
    'badgeNone': 'अप्रमाणित',
    'badgePhoneVerified': 'फोन पडताळणी झाली',
    'badgeIdChecked': 'ओळखपत्र तपासले',
    'badgeDisclaimer': 'हा बॅज फक्त ओळख पडताळणी दर्शवतो, कामाची गुणवत्ता नाही.',
    'changeLocation': 'बदला',
    'stepProgressLabel': 'टप्पा {current} / {total}',
    'draftSaved': 'मसुदा जतन केला',
    'statusDraft': 'मसुदा',
    'statusPending': 'मंजुरीच्या प्रतीक्षेत',
    'statusChangesRequested': 'बदल आवश्यक',
    'statusApproved': 'मंजूर',
    'statusRejected': 'नाकारले',
    'statusPaused': 'तात्पुरते थांबवले',
    'statusSuspended': 'निलंबित',
    'stateSkeleton': 'लोड होत आहे',
    'stateEmpty': 'रिकामे',
    'stateError': 'त्रुटी',
    'stateOffline': 'ऑफलाइन',
    'emptyTitle': 'जवळपास कारागीर सापडले नाहीत',
    'emptySubtitle': 'शोध अंतर वाढवून पहा किंवा दुसरे गाव निवडा.',
    'emptyCta': 'शोध क्षेत्र वाढवा',
    'errorTitle': 'यादी लोड होऊ शकली नाही',
    'errorSubtitle': 'इंटरनेट कमजोर वाटत आहे. कृपया पुन्हा प्रयत्न करा.',
    'retryButton': 'पुन्हा प्रयत्न करा',
    'offlineBanner': 'तुम्ही ऑफलाइन आहात. जतन केलेल्या सेवा दिसत आहेत.',
    'locationPrimerTitle': 'लोकेशन का आवश्यक आहे',
    'locationPrimerBody':
        'जवळचे कारागीर दाखवण्यासाठी फक्त अंदाजे लोकेशन वापरले जाते. तुम्ही पिन कोड किंवा गाव देखील निवडू शकता.',
    'locationPrimerAllow': 'लोकेशन परवानगी द्या',
    'cameraPrimerTitle': 'कॅमेरा का आवश्यक आहे',
    'cameraPrimerBody':
        'प्रोफाइल किंवा कामाचे फोटो जोडण्यासाठी कॅमेरा वापरा. तुम्ही गॅलरीतूनही फोटो निवडू शकता.',
    'cameraPrimerAllow': 'कॅमेरा उघडा',
    'notNow': 'आत्ता नको',
    'sampleWorkerName': 'रमेश पवार',
    'sampleWorkerService': 'इलेक्ट्रिशियन',
    'sampleWorkerVillage': 'वाळूज, छ. संभाजीनगर',
    'sampleLocationLabel': 'वाळूज (431136)',
    'bodySampleText':
        'तुमच्या गावाजवळील विश्वसनीय इलेक्ट्रिशियन, प्लंबर, मेकॅनिक आणि इतर कारागीर काही मिनिटांत शोधा.',
    'mainActionHint': 'तळाशी एक मुख्य कृती बटण (प्रत्येक स्क्रीनवर एकच)',
    'colorPrimary': 'मुख्य निळा',
    'colorAccent': 'केशरी (गडद मजकूर)',
    'colorSuccess': 'यश / उपलब्ध',
    'colorError': 'त्रुटी',
    'colorBackground': 'पार्श्वभूमी',
    'colorSurface': 'कार्ड पृष्ठभाग',
    'colorWarning': 'सूचना',
  };

  static const Map<String, String> _hi = {
    'appName': 'आपला कारागीर',
    'galleryTitle': 'घटक गैलरी',
    'gallerySubtitle': 'चरण १ (MVP) डिज़ाइन सिस्टम — UI पूर्वावलोकन',
    'languageLabel': 'भाषा',
    'langMr': 'मराठी',
    'langHi': 'हिन्दी',
    'langEn': 'English',
    'accessibilityPreview': 'सुलभता पूर्वावलोकन',
    'scale200Toggle': '२००% टेक्स्ट आकार',
    'width320Toggle': '320dp चौड़ाई फ़्रेम',
    'sectionColors': '१. रंग टोकन',
    'sectionTypography': '२. फ़ॉन्ट शैली (Noto Sans Devanagari)',
    'sectionButtons': '३. बटन (न्यूनतम 48dp)',
    'sectionInputs': '४. टेक्स्ट फ़ील्ड और OTP बॉक्स',
    'sectionCategories': '५. सेवा श्रेणी टाइल्स (न्यूनतम 96dp)',
    'sectionWorkerCard': '६. कारीगर कार्ड और बैज',
    'sectionStatusChips': '७. प्रोफ़ाइल स्थिति',
    'sectionStepBar': '८. चरण प्रगति पट्टी',
    'sectionPermissionPrimer': '९. अनुमति सूचना',
    'sectionStates': '१०. सूची स्थितियाँ',
    'primaryAction': 'आगे बढ़ें',
    'secondaryAction': 'स्थान बदलें',
    'accentAction': 'कारीगर को कॉल करें',
    'destructiveAction': 'खाता हटाएं',
    'loadingAction': 'ड्राफ्ट सहेजा जा रहा है…',
    'disabledAction': 'उपलब्ध नहीं',
    'mobileLabel': 'मोबाइल नंबर',
    'mobileHint': '10 अंकों का नंबर (6 से 9 से शुरू)',
    'mobileHelper': 'आप कीबोर्ड से वॉइस टाइपिंग का उपयोग कर सकते हैं।',
    'mobileError': '6 से 9 से शुरू होने वाला मान्य 10 अंकों का मोबाइल नंबर दर्ज करें।',
    'otpLabel': '6 अंकों का OTP',
    'otpErrorAttempts': 'गलत OTP। {count} प्रयास शेष।',
    'otpResendIn': '{seconds} सेकंड में OTP फिर भेजें',
    'catElectrical': 'इलेक्ट्रिकल',
    'catPlumbing': 'प्लंबिंग',
    'catPainting': 'पेंटिंग',
    'catCarpentry': 'बढ़ईगीरी',
    'catVehicle': 'वाहन सेवा',
    'catOther': 'अन्य सेवा',
    'available': 'उपलब्ध',
    'notAvailable': 'उपलब्ध नहीं',
    'distanceAboutKm': 'लगभग {km} कि.मी.',
    'visitingChargeAmount': 'विज़िट शुल्क: ₹{amount}',
    'visitingChargeFree': 'विज़िट शुल्क: निःशुल्क',
    'experienceYears': '{years} वर्ष अनुभव',
    'callButton': 'कॉल करें',
    'whatsappButton': 'WhatsApp',
    'viewProfile': 'प्रोफ़ाइल देखें',
    'badgeNone': 'असत्यापित',
    'badgePhoneVerified': 'फ़ोन सत्यापित',
    'badgeIdChecked': 'पहचान पत्र जाँचा गया',
    'badgeDisclaimer': 'यह बैज केवल पहचान जांच दर्शाता है, कार्य की गुणवत्ता नहीं।',
    'changeLocation': 'बदलें',
    'stepProgressLabel': 'चरण {current} / {total}',
    'draftSaved': 'ड्राफ्ट सहेजा गया',
    'statusDraft': 'ड्राफ्ट',
    'statusPending': 'समीक्षाधीन',
    'statusChangesRequested': 'बदलाव आवश्यक',
    'statusApproved': 'स्वीकृत',
    'statusRejected': 'अस्वीकृत',
    'statusPaused': 'रोका गया',
    'statusSuspended': 'निलंबित',
    'stateSkeleton': 'लोड हो रहा है',
    'stateEmpty': 'खाली',
    'stateError': 'त्रुटि',
    'stateOffline': 'ऑफ़लाइन',
    'emptyTitle': 'आस-पास कोई कारीगर नहीं मिला',
    'emptySubtitle': 'खोज का दायरा बढ़ाएं या दूसरा गांव चुनें।',
    'emptyCta': 'खोज क्षेत्र बढ़ाएं',
    'errorTitle': 'सूची लोड नहीं हो सकी',
    'errorSubtitle': 'नेटवर्क कमजोर है। कृपया फिर से प्रयास करें।',
    'retryButton': 'फिर प्रयास करें',
    'offlineBanner': 'आप ऑफ़लाइन हैं। सहेजी गई सेवाएं दिख रही हैं।',
    'locationPrimerTitle': 'लोकेशन क्यों ज़रूरी है',
    'locationPrimerBody':
        'आस-पास के कारीगर दिखाने के लिए केवल अनुमानित लोकेशन ली जाती है। आप पिन कोड या गांव भी चुन सकते हैं।',
    'locationPrimerAllow': 'लोकेशन अनुमति दें',
    'cameraPrimerTitle': 'कैमरा क्यों ज़रूरी है',
    'cameraPrimerBody':
        'प्रोफ़ाइल या काम की फ़ोटो जोड़ने के लिए कैमरा उपयोग करें। आप गैलरी से भी चुन सकते हैं।',
    'cameraPrimerAllow': 'कैमरा खोलें',
    'notNow': 'अभी नहीं',
    'sampleWorkerName': 'रमेश पवार',
    'sampleWorkerService': 'इलेक्ट्रीशियन',
    'sampleWorkerVillage': 'वालूज, छ. संभाजीनगर',
    'sampleLocationLabel': 'वालूज (431136)',
    'bodySampleText':
        'अपने गांव के पास भरोसेमंद इलेक्ट्रीशियन, प्लंबर, मैकेनिक और अन्य कारीगर कुछ ही मिनटों में खोजें।',
    'mainActionHint': 'नीचे एक मुख्य बटन (हर स्क्रीन पर एक)',
    'colorPrimary': 'मुख्य नीला',
    'colorAccent': 'केसरी (गहरा टेक्स्ट)',
    'colorSuccess': 'सफलता / उपलब्ध',
    'colorError': 'त्रुटि',
    'colorBackground': 'पृष्ठभूमि',
    'colorSurface': 'कार्ड सतह',
    'colorWarning': 'चेतावनी',
  };
}

class _AkLocalizationsDelegate extends LocalizationsDelegate<AkLocalizations> {
  const _AkLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AkLocalizations.supportedLocales
          .any((l) => l.languageCode == locale.languageCode);

  @override
  Future<AkLocalizations> load(Locale locale) {
    return SynchronousFuture<AkLocalizations>(AkLocalizations(locale));
  }

  @override
  bool shouldReload(_AkLocalizationsDelegate old) => false;
}
