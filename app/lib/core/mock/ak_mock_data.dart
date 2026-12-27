import 'package:flutter/material.dart';
import '../models/ak_models.dart';

/// Complete SRS Section 12.2 categories (6) and subcategories (35) with
/// Marathi, Hindi, English labels and local search keywords.
const List<AkServiceCategory> kServiceCategories = <AkServiceCategory>[
  AkServiceCategory(
    id: 'electrical',
    name: AkLocalizedText(
      en: 'Electrical Services',
      mr: 'इलेक्ट्रिकल सेवा',
      hi: 'इलेक्ट्रिकल सेवाएं',
    ),
    icon: Icons.electrical_services_rounded,
    subcategories: [
      AkSubcategory(
        id: 'electrician',
        categoryId: 'electrical',
        name: AkLocalizedText(
          en: 'Electrician',
          mr: 'इलेक्ट्रिशियन',
          hi: 'इलेक्ट्रीशियन',
        ),
        keywords: ['light wala', 'bijli', 'current', 'लाईट वाला', 'विज'],
      ),
      AkSubcategory(
        id: 'wireman',
        categoryId: 'electrical',
        name: AkLocalizedText(
          en: 'Wireman',
          mr: 'वायरमन',
          hi: 'वायरमैन',
        ),
        keywords: ['wiring', 'wire', 'तार'],
      ),
      AkSubcategory(
        id: 'fan_repair',
        categoryId: 'electrical',
        name: AkLocalizedText(
          en: 'Fan Repair',
          mr: 'पंखा दुरुस्ती',
          hi: 'पंखा मरम्मत',
        ),
        keywords: ['pankha', 'ceiling fan', 'cooler', 'पंखा'],
      ),
      AkSubcategory(
        id: 'motor_repair',
        categoryId: 'electrical',
        name: AkLocalizedText(
          en: 'Motor Repair',
          mr: 'मोटर दुरुस्ती',
          hi: 'मोटर मरम्मत',
        ),
        keywords: ['submersible', 'pump motor', 'winding', 'मोटर'],
      ),
      AkSubcategory(
        id: 'inverter_services',
        categoryId: 'electrical',
        name: AkLocalizedText(
          en: 'Inverter Services',
          mr: 'इन्व्हर्टर सेवा',
          hi: 'इन्वर्टर सेवाएं',
        ),
        keywords: ['battery', 'ups', 'inverter', 'इन्व्हर्टर'],
      ),
      AkSubcategory(
        id: 'home_wiring',
        categoryId: 'electrical',
        name: AkLocalizedText(
          en: 'Home Wiring',
          mr: 'घरगुती वायरिंग',
          hi: 'घरेलू वायरिंग',
        ),
        keywords: ['house wiring', 'switchboard', 'mcb', 'वायरिंग'],
      ),
    ],
  ),
  AkServiceCategory(
    id: 'plumbing',
    name: AkLocalizedText(
      en: 'Plumbing Services',
      mr: 'प्लंबिंग सेवा',
      hi: 'प्लंबिंग सेवाएं',
    ),
    icon: Icons.plumbing_rounded,
    subcategories: [
      AkSubcategory(
        id: 'plumber',
        categoryId: 'plumbing',
        name: AkLocalizedText(en: 'Plumber', mr: 'प्लंबर', hi: 'प्लंबर'),
        keywords: ['nal wala', 'leakage', 'pipe', 'नळ वाला'],
      ),
      AkSubcategory(
        id: 'pipe_repair',
        categoryId: 'plumbing',
        name: AkLocalizedText(
          en: 'Pipe Repair',
          mr: 'पाईप दुरुस्ती',
          hi: 'पाइप मरम्मत',
        ),
        keywords: ['pvc', 'leak', 'पाईप'],
      ),
      AkSubcategory(
        id: 'tap_repair',
        categoryId: 'plumbing',
        name: AkLocalizedText(
          en: 'Tap Repair',
          mr: 'नळ दुरुस्ती',
          hi: 'नल मरम्मत',
        ),
        keywords: ['faucet', 'nal', 'mixer', 'नळ'],
      ),
      AkSubcategory(
        id: 'water_tank_services',
        categoryId: 'plumbing',
        name: AkLocalizedText(
          en: 'Water Tank Services',
          mr: 'पाण्याची टाकी सेवा',
          hi: 'पानी की टंकी सेवा',
        ),
        keywords: ['tank cleaning', 'sintex', 'टाकी'],
      ),
      AkSubcategory(
        id: 'water_pump_repair',
        categoryId: 'plumbing',
        name: AkLocalizedText(
          en: 'Water Pump Repair',
          mr: 'वॉटर पंप दुरुस्ती',
          hi: 'वॉटर पंप मरम्मत',
        ),
        keywords: ['borewell', 'pump', 'पंप'],
      ),
    ],
  ),
  AkServiceCategory(
    id: 'painting',
    name: AkLocalizedText(
      en: 'Painting Services',
      mr: 'रंगकाम सेवा',
      hi: 'पेंटिंग सेवाएं',
    ),
    icon: Icons.format_paint_rounded,
    subcategories: [
      AkSubcategory(
        id: 'house_painter',
        categoryId: 'painting',
        name: AkLocalizedText(
          en: 'House Painter',
          mr: 'घर रंगारी',
          hi: 'हाउस पेंटर',
        ),
        keywords: ['rangari', 'painter', 'color', 'रंगारी'],
      ),
      AkSubcategory(
        id: 'wall_painting',
        categoryId: 'painting',
        name: AkLocalizedText(
          en: 'Wall Painting',
          mr: 'भिंत रंगकाम',
          hi: 'दीवार पेंटिंग',
        ),
        keywords: ['interior', 'exterior', 'distemper', 'रंग'],
      ),
      AkSubcategory(
        id: 'putty_work',
        categoryId: 'painting',
        name: AkLocalizedText(
          en: 'Putty Work',
          mr: 'पुट्टी काम',
          hi: 'पुट्टी कार्य',
        ),
        keywords: ['pop', 'birla putty', 'putty', 'पुट्टी'],
      ),
      AkSubcategory(
        id: 'waterproofing',
        categoryId: 'painting',
        name: AkLocalizedText(
          en: 'Waterproofing',
          mr: 'वॉटरप्रूफिंग',
          hi: 'वॉटरप्रूफिंग',
        ),
        keywords: ['seepage', 'damp', 'roof leak', 'गळती'],
      ),
      AkSubcategory(
        id: 'furniture_polishing',
        categoryId: 'painting',
        name: AkLocalizedText(
          en: 'Furniture Polishing',
          mr: 'फर्निचर पॉलिश',
          hi: 'फर्नीचर पॉलिशिंग',
        ),
        keywords: ['varnish', 'polish', 'wood polish', 'पॉलिश'],
      ),
    ],
  ),
  AkServiceCategory(
    id: 'carpentry',
    name: AkLocalizedText(
      en: 'Carpentry Services',
      mr: 'सुतारकाम सेवा',
      hi: 'बढ़ईगीरी सेवाएं',
    ),
    icon: Icons.handyman_rounded,
    subcategories: [
      AkSubcategory(
        id: 'carpenter',
        categoryId: 'carpentry',
        name: AkLocalizedText(en: 'Carpenter', mr: 'सुतार', hi: 'बढ़ई'),
        keywords: ['sutar', 'wood', 'furniture', 'सुतार'],
      ),
      AkSubcategory(
        id: 'door_repair',
        categoryId: 'carpentry',
        name: AkLocalizedText(
          en: 'Door Repair',
          mr: 'दरवाजा दुरुस्ती',
          hi: 'दरवाज़ा मरम्मत',
        ),
        keywords: ['darwaja', 'hinge', 'latch', 'दरवाजा'],
      ),
      AkSubcategory(
        id: 'window_repair',
        categoryId: 'carpentry',
        name: AkLocalizedText(
          en: 'Window Repair',
          mr: 'खिडकी दुरुस्ती',
          hi: 'खिड़की मरम्मत',
        ),
        keywords: ['khidki', 'mesh', 'खिडकी'],
      ),
      AkSubcategory(
        id: 'furniture_repair',
        categoryId: 'carpentry',
        name: AkLocalizedText(
          en: 'Furniture Repair',
          mr: 'फर्निचर दुरुस्ती',
          hi: 'फर्नीचर मरम्मत',
        ),
        keywords: ['bed', 'cupboard', 'chair', 'table'],
      ),
      AkSubcategory(
        id: 'wooden_furniture_work',
        categoryId: 'carpentry',
        name: AkLocalizedText(
          en: 'Wooden Furniture Work',
          mr: 'लाकडी फर्निचर काम',
          hi: 'लकड़ी फर्नीचर कार्य',
        ),
        keywords: ['plywood', 'modular', 'carpentry', 'लाकडी'],
      ),
    ],
  ),
  AkServiceCategory(
    id: 'vehicle',
    name: AkLocalizedText(
      en: 'Vehicle Services',
      mr: 'वाहन सेवा',
      hi: 'वाहन सेवाएं',
    ),
    icon: Icons.two_wheeler_rounded,
    subcategories: [
      AkSubcategory(
        id: 'two_wheeler_mechanic',
        categoryId: 'vehicle',
        name: AkLocalizedText(
          en: 'Two-Wheeler Mechanic',
          mr: 'दुचाकी मेकॅनिक',
          hi: 'दोपहिया मैकेनिक',
        ),
        keywords: ['bike', 'scooter', 'motorcycle', 'गाडी'],
      ),
      AkSubcategory(
        id: 'three_wheeler_mechanic',
        categoryId: 'vehicle',
        name: AkLocalizedText(
          en: 'Three-Wheeler Mechanic',
          mr: 'तीनचाकी मेकॅनिक',
          hi: 'तिपहिया मैकेनिक',
        ),
        keywords: ['auto', 'rickshaw', 'रिक्षा'],
      ),
      AkSubcategory(
        id: 'four_wheeler_mechanic',
        categoryId: 'vehicle',
        name: AkLocalizedText(
          en: 'Four-Wheeler Mechanic',
          mr: 'चारचाकी मेकॅनिक',
          hi: 'चारपहिया मैकेनिक',
        ),
        keywords: ['car', 'tractor', 'jeep', 'कार'],
      ),
      AkSubcategory(
        id: 'puncture_repair',
        categoryId: 'vehicle',
        name: AkLocalizedText(
          en: 'Puncture Repair',
          mr: 'पंक्चर दुरुस्ती',
          hi: 'पंक्चर मरम्मत',
        ),
        keywords: ['tyre puncture', 'tube', 'air', 'पंक्चर'],
      ),
      AkSubcategory(
        id: 'battery_services',
        categoryId: 'vehicle',
        name: AkLocalizedText(
          en: 'Battery Services',
          mr: 'बॅटरी सेवा',
          hi: 'बैटरी सेवाएं',
        ),
        keywords: ['jumpstart', 'car battery', 'बॅटरी'],
      ),
      AkSubcategory(
        id: 'tyre_services',
        categoryId: 'vehicle',
        name: AkLocalizedText(
          en: 'Tyre Services',
          mr: 'टायर सेवा',
          hi: 'टायर सेवाएं',
        ),
        keywords: ['wheel', 'tyre change', 'टायर'],
      ),
    ],
  ),
  AkServiceCategory(
    id: 'other',
    name: AkLocalizedText(
      en: 'Other Services',
      mr: 'इतर सेवा',
      hi: 'अन्य सेवाएं',
    ),
    icon: Icons.home_repair_service_rounded,
    subcategories: [
      AkSubcategory(
        id: 'welder',
        categoryId: 'other',
        name: AkLocalizedText(en: 'Welder', mr: 'वेल्डर', hi: 'वेल्डर'),
        keywords: ['welding', 'gate', 'grill', 'वेल्डिंग'],
      ),
      AkSubcategory(
        id: 'mason',
        categoryId: 'other',
        name: AkLocalizedText(en: 'Mason', mr: 'गवंडी', hi: 'राजमिस्त्री'),
        keywords: ['gavandi', 'brick', 'tiles', 'plaster', 'गवंडी'],
      ),
      AkSubcategory(
        id: 'ac_technician',
        categoryId: 'other',
        name: AkLocalizedText(
          en: 'AC Technician',
          mr: 'एसी तंत्रज्ञ',
          hi: 'एसी तकनीशियन',
        ),
        keywords: ['ac repair', 'gas filling', 'air conditioner'],
      ),
      AkSubcategory(
        id: 'refrigerator_technician',
        categoryId: 'other',
        name: AkLocalizedText(
          en: 'Refrigerator Technician',
          mr: 'फ्रिज दुरुस्ती',
          hi: 'फ्रिज तकनीशियन',
        ),
        keywords: ['fridge', 'cooling', 'फ्रिज'],
      ),
      AkSubcategory(
        id: 'tv_repair',
        categoryId: 'other',
        name: AkLocalizedText(
          en: 'TV Repair',
          mr: 'टीव्ही दुरुस्ती',
          hi: 'टीवी मरम्मत',
        ),
        keywords: ['led tv', 'dish', 'tv'],
      ),
      AkSubcategory(
        id: 'home_appliance_repair',
        categoryId: 'other',
        name: AkLocalizedText(
          en: 'Home Appliance Repair',
          mr: 'घरगुती उपकरणे दुरुस्ती',
          hi: 'घरेलू उपकरण मरम्मत',
        ),
        keywords: ['mixer', 'washing machine', 'geyser', 'iron'],
      ),
      AkSubcategory(
        id: 'cleaning_services',
        categoryId: 'other',
        name: AkLocalizedText(
          en: 'Cleaning Services',
          mr: 'स्वच्छता सेवा',
          hi: 'सफाई सेवाएं',
        ),
        keywords: ['safai', 'home cleaning', 'सफाई'],
      ),
      AkSubcategory(
        id: 'locksmith',
        categoryId: 'other',
        name: AkLocalizedText(
          en: 'Locksmith',
          mr: 'कुलूप व चावी काम',
          hi: 'ताला-चाबी वाला',
        ),
        keywords: ['key', 'lock', 'chavi', 'चावी', 'कुलूप'],
      ),
    ],
  ),
];

/// Maharashtra LGD-style mock locations (State → District → Taluka → Village/PIN).
const List<AkVillage> kMockVillages = <AkVillage>[
  AkVillage(
    id: 'v-waluj',
    lgdCode: 547120,
    pincode: '431136',
    talukaId: 't-gangapur',
    districtId: 'd-csn',
    stateId: 's-mh',
    name: AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
    talukaName: AkLocalizedText(en: 'Gangapur', mr: 'गंगापूर', hi: 'गंगापुर'),
    districtName: AkLocalizedText(
      en: 'Chh. Sambhajinagar',
      mr: 'छ. संभाजीनगर',
      hi: 'छ. संभाजीनगर',
    ),
    stateName: AkLocalizedText(en: 'Maharashtra', mr: 'महाराष्ट्र', hi: 'महाराष्ट्र'),
  ),
  AkVillage(
    id: 'v-cidco',
    lgdCode: 547001,
    pincode: '431003',
    talukaId: 't-csn',
    districtId: 'd-csn',
    stateId: 's-mh',
    name: AkLocalizedText(en: 'CIDCO N-5', mr: 'सिडको एन-५', hi: 'सिडको एन-5'),
    talukaName: AkLocalizedText(
      en: 'Chh. Sambhajinagar',
      mr: 'छ. संभाजीनगर',
      hi: 'छ. संभाजीनगर',
    ),
    districtName: AkLocalizedText(
      en: 'Chh. Sambhajinagar',
      mr: 'छ. संभाजीनगर',
      hi: 'छ. संभाजीनगर',
    ),
    stateName: AkLocalizedText(en: 'Maharashtra', mr: 'महाराष्ट्र', hi: 'महाराष्ट्र'),
  ),
  AkVillage(
    id: 'v-paithan',
    lgdCode: 547350,
    pincode: '431107',
    talukaId: 't-paithan',
    districtId: 'd-csn',
    stateId: 's-mh',
    name: AkLocalizedText(en: 'Paithan', mr: 'पैठण', hi: 'पैठण'),
    talukaName: AkLocalizedText(en: 'Paithan', mr: 'पैठण', hi: 'पैठण'),
    districtName: AkLocalizedText(
      en: 'Chh. Sambhajinagar',
      mr: 'छ. संभाजीनगर',
      hi: 'छ. संभाजीनगर',
    ),
    stateName: AkLocalizedText(en: 'Maharashtra', mr: 'महाराष्ट्र', hi: 'महाराष्ट्र'),
  ),
  AkVillage(
    id: 'v-pimpalgaon',
    lgdCode: 550214,
    pincode: '422209',
    talukaId: 't-niphad',
    districtId: 'd-nsk',
    stateId: 's-mh',
    name: AkLocalizedText(
      en: 'Pimpalgaon Baswant',
      mr: 'पिंपळगाव बसवंत',
      hi: 'पिंपलगांव बसवंत',
    ),
    talukaName: AkLocalizedText(en: 'Niphad', mr: 'निफाड', hi: 'निफाड'),
    districtName: AkLocalizedText(en: 'Nashik', mr: 'नाशिक', hi: 'नासिक'),
    stateName: AkLocalizedText(en: 'Maharashtra', mr: 'महाराष्ट्र', hi: 'महाराष्ट्र'),
  ),
  AkVillage(
    id: 'v-sinnar',
    lgdCode: 550410,
    pincode: '422103',
    talukaId: 't-sinnar',
    districtId: 'd-nsk',
    stateId: 's-mh',
    name: AkLocalizedText(en: 'Sinnar', mr: 'सिन्नर', hi: 'सिन्नर'),
    talukaName: AkLocalizedText(en: 'Sinnar', mr: 'सिन्नर', hi: 'सिन्नर'),
    districtName: AkLocalizedText(en: 'Nashik', mr: 'नाशिक', hi: 'नासिक'),
    stateName: AkLocalizedText(en: 'Maharashtra', mr: 'महाराष्ट्र', hi: 'महाराष्ट्र'),
  ),
  AkVillage(
    id: 'v-baramati',
    lgdCode: 556900,
    pincode: '413102',
    talukaId: 't-baramati',
    districtId: 'd-pun',
    stateId: 's-mh',
    name: AkLocalizedText(en: 'Baramati', mr: 'बारामती', hi: 'बारामती'),
    talukaName: AkLocalizedText(en: 'Baramati', mr: 'बारामती', hi: 'बारामती'),
    districtName: AkLocalizedText(en: 'Pune', mr: 'पुणे', hi: 'पुणे'),
    stateName: AkLocalizedText(en: 'Maharashtra', mr: 'महाराष्ट्र', hi: 'महाराष्ट्र'),
  ),
  AkVillage(
    id: 'v-junnar',
    lgdCode: 556112,
    pincode: '410502',
    talukaId: 't-junnar',
    districtId: 'd-pun',
    stateId: 's-mh',
    name: AkLocalizedText(en: 'Junnar', mr: 'जुन्नर', hi: 'जुन्नर'),
    talukaName: AkLocalizedText(en: 'Junnar', mr: 'जुन्नर', hi: 'जुन्नर'),
    districtName: AkLocalizedText(en: 'Pune', mr: 'पुणे', hi: 'पुणे'),
    stateName: AkLocalizedText(en: 'Maharashtra', mr: 'महाराष्ट्र', hi: 'महाराष्ट्र'),
  ),
];

/// Realistic approved Phase 1 workers (strictly public-safe fields only).
const List<AkWorkerProfile> kMockWorkers = <AkWorkerProfile>[
  AkWorkerProfile(
    id: 'w-001',
    workerCode: 'AK-MH-000123',
    name: AkLocalizedText(en: 'Ramesh Pawar', mr: 'रमेश पवार', hi: 'रमेश पवार'),
    initials: 'RP',
    categoryId: 'electrical',
    subcategoryIds: ['electrician', 'fan_repair', 'home_wiring', 'inverter_services'],
    primaryService: AkLocalizedText(
      en: 'Electrician',
      mr: 'इलेक्ट्रिशियन',
      hi: 'इलेक्ट्रीशियन',
    ),
    description: AkLocalizedText(
      en: 'Experienced in home wiring, ceiling fans, inverter setup and short-circuit faults across Waluj and nearby villages.',
      mr: 'वाळूज आणि परिसरात घरगुती वायरिंग, पंखे, इन्व्हर्टर आणि शॉर्ट सर्किट दुरुस्तीचा ८ वर्षांचा अनुभव.',
      hi: 'वालूज और आस-पास के गांवों में घरेलू वायरिंग, पंखे, इन्वर्टर और शॉर्ट-सर्किट मरम्मत का 8 वर्ष अनुभव।',
    ),
    villageId: 'v-waluj',
    villageLabel: AkLocalizedText(
      en: 'Waluj',
      mr: 'वाळूज',
      hi: 'वालूज',
    ),
    serviceAreas: [
      AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
      AkLocalizedText(en: 'Pandharpur', mr: 'पंढरपूर', hi: 'पंढरपुर'),
      AkLocalizedText(en: 'Jogeshwari', mr: 'जोगेश्वरी', hi: 'जोगेश्वरी'),
    ],
    distanceKm: 2.0,
    availability: AkAvailability.available,
    verificationLevel: AkVerificationLevel.idChecked,
    experienceYears: 8,
    visitingCharge: 100,
    workingHours: AkLocalizedText(
      en: 'Mon–Sun · 8:00 AM – 8:00 PM',
      mr: 'सोम–रवि · सकाळी ८:०० – रात्री ८:००',
      hi: 'सोम–रवि · सुबह 8:00 – रात 8:00',
    ),
    services: [
      AkWorkerServiceCharge(
        subcategoryId: 'electrician',
        label: AkLocalizedText(en: 'General fault check', mr: 'सामान्य तपासणी', hi: 'सामान्य जांच'),
        chargeType: AkChargeType.startingFrom,
        amount: 150,
        isPrimary: true,
      ),
      AkWorkerServiceCharge(
        subcategoryId: 'fan_repair',
        label: AkLocalizedText(en: 'Ceiling fan repair', mr: 'छताचा पंखा दुरुस्ती', hi: 'छत पंखा मरम्मत'),
        chargeType: AkChargeType.fixed,
        amount: 200,
      ),
      AkWorkerServiceCharge(
        subcategoryId: 'home_wiring',
        label: AkLocalizedText(en: 'Full home wiring', mr: 'संपूर्ण घर वायरिंग', hi: 'पूरा घर वायरिंग'),
        chargeType: AkChargeType.onInspection,
      ),
    ],
    workPhotoLabels: [
      AkLocalizedText(en: 'MCB board setup', mr: 'MCB बोर्ड काम', hi: 'MCB बोर्ड कार्य'),
      AkLocalizedText(en: 'Inverter wiring', mr: 'इन्व्हर्टर वायरिंग', hi: 'इन्वर्टर वायरिंग'),
      AkLocalizedText(en: 'Fan installation', mr: 'पंखा बसवणे', hi: 'पंखा लगाना'),
    ],
    callConsented: true,
    whatsappConsented: true,
    maskedPhonePreview: '+91 98XXX XX412',
    whatsappInstalled: true,
  ),
  AkWorkerProfile(
    id: 'w-002',
    workerCode: 'AK-MH-000148',
    name: AkLocalizedText(en: 'Sandeep Jadhav', mr: 'संदीप जाधव', hi: 'संदीप जाधव'),
    initials: 'SJ',
    categoryId: 'electrical',
    subcategoryIds: ['electrician', 'motor_repair', 'wireman'],
    primaryService: AkLocalizedText(
      en: 'Motor Repair',
      mr: 'मोटर दुरुस्ती',
      hi: 'मोटर मरम्मत',
    ),
    description: AkLocalizedText(
      en: 'Submersible pump motor winding, starter repair and farm electricity maintenance.',
      mr: 'सबमर्सिबल पंप मोटर वाइंडिंग, स्टार्टर दुरुस्ती आणि शेती विज देखभाल.',
      hi: 'सबमर्सिबल पंप मोटर वाइंडिंग, स्टार्टर मरम्मत और कृषि बिजली देखभाल।',
    ),
    villageId: 'v-waluj',
    villageLabel: AkLocalizedText(en: 'Gangapur Road', mr: 'गंगापूर रोड', hi: 'गंगापुर रोड'),
    serviceAreas: [
      AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
      AkLocalizedText(en: 'Gangapur', mr: 'गंगापूर', hi: 'गंगापुर'),
    ],
    distanceKm: 4.0,
    availability: AkAvailability.available,
    verificationLevel: AkVerificationLevel.phoneVerified,
    experienceYears: 12,
    visitingCharge: 150,
    workingHours: AkLocalizedText(
      en: 'Mon–Sat · 9:00 AM – 7:00 PM',
      mr: 'सोम–शनि · सकाळी ९:०० – संध्या ७:००',
      hi: 'सोम–शनि · सुबह 9:00 – शाम 7:00',
    ),
    services: [
      AkWorkerServiceCharge(
        subcategoryId: 'motor_repair',
        label: AkLocalizedText(en: 'Motor winding', mr: 'मोटर वाइंडिंग', hi: 'मोटर वाइंडिंग'),
        chargeType: AkChargeType.onInspection,
        isPrimary: true,
      ),
      AkWorkerServiceCharge(
        subcategoryId: 'wireman',
        label: AkLocalizedText(en: 'Starter check', mr: 'स्टार्टर तपासणी', hi: 'स्टार्टर जांच'),
        chargeType: AkChargeType.fixed,
        amount: 250,
      ),
    ],
    workPhotoLabels: [
      AkLocalizedText(en: 'Farm motor coil', mr: 'शेती मोटर कॉईल', hi: 'कृषि मोटर कॉइल'),
      AkLocalizedText(en: 'Panel starter', mr: 'पॅनेल स्टार्टर', hi: 'पैनल स्टार्टर'),
    ],
    callConsented: true,
    whatsappConsented: false,
    maskedPhonePreview: '+91 97XXX XX208',
  ),
  AkWorkerProfile(
    id: 'w-003',
    workerCode: 'AK-MH-000172',
    name: AkLocalizedText(en: 'Mahesh Kulkarni', mr: 'महेश कुलकर्णी', hi: 'महेश कुलकर्णी'),
    initials: 'MK',
    categoryId: 'plumbing',
    subcategoryIds: ['plumber', 'pipe_repair', 'tap_repair', 'water_tank_services'],
    primaryService: AkLocalizedText(en: 'Plumber', mr: 'प्लंबर', hi: 'प्लंबर'),
    description: AkLocalizedText(
      en: 'Fast repair for leaking pipes, broken taps, bathroom fittings and overhead water tanks.',
      mr: 'गळणारे पाईप, नळ दुरुस्ती, बाथरूम फिटिंग आणि पाण्याच्या टाकीचे काम त्वरित केले जाते.',
      hi: 'लीक पाइप, नल मरम्मत, बाथरूम फिटिंग और पानी की टंकी का काम तुरंत किया जाता है।',
    ),
    villageId: 'v-waluj',
    villageLabel: AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
    serviceAreas: [
      AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
      AkLocalizedText(en: 'Bajaj Nagar', mr: 'बजाज नगर', hi: 'बजाज नगर'),
    ],
    distanceKm: 3.0,
    availability: AkAvailability.available,
    verificationLevel: AkVerificationLevel.idChecked,
    experienceYears: 6,
    visitingCharge: 0,
    workingHours: AkLocalizedText(
      en: '24 hours (emergency calls)',
      mr: '२४ तास (आपत्कालीन सेवा)',
      hi: '24 घंटे (आपातकालीन सेवा)',
    ),
    services: [
      AkWorkerServiceCharge(
        subcategoryId: 'tap_repair',
        label: AkLocalizedText(en: 'Tap replacement', mr: 'नळ बदलणे', hi: 'नल बदलना'),
        chargeType: AkChargeType.fixed,
        amount: 120,
        isPrimary: true,
      ),
      AkWorkerServiceCharge(
        subcategoryId: 'water_tank_services',
        label: AkLocalizedText(en: 'Tank cleaning', mr: 'टाकी स्वच्छता', hi: 'टंकी सफाई'),
        chargeType: AkChargeType.startingFrom,
        amount: 500,
      ),
    ],
    workPhotoLabels: [
      AkLocalizedText(en: 'CPVC pipe line', mr: 'CPVC पाईप लाईन', hi: 'CPVC पाइप लाइन'),
      AkLocalizedText(en: 'Overhead tank fit', mr: 'टाकी फिटिंग', hi: 'टंकी फिटिंग'),
    ],
    callConsented: true,
    whatsappConsented: true,
    maskedPhonePreview: '+91 94XXX XX619',
  ),
  AkWorkerProfile(
    id: 'w-004',
    workerCode: 'AK-MH-000199',
    name: AkLocalizedText(en: 'Ganesh Shinde', mr: 'गणेश शिंदे', hi: 'गणेश शिंदे'),
    initials: 'GS',
    categoryId: 'plumbing',
    subcategoryIds: ['plumber', 'water_pump_repair', 'pipe_repair'],
    primaryService: AkLocalizedText(
      en: 'Water Pump Repair',
      mr: 'वॉटर पंप दुरुस्ती',
      hi: 'वॉटर पंप मरम्मत',
    ),
    description: AkLocalizedText(
      en: 'Domestic water pump, borewell fitting and pipeline welding services.',
      mr: 'घरगुती वॉटर पंप, बोअरवेल फिटिंग आणि पाईपलाईन दुरुस्ती सेवा.',
      hi: 'घरेलू वॉटर पंप, बोरवेल फिटिंग और पाइपलाइन मरम्मत सेवा।',
    ),
    villageId: 'v-cidco',
    villageLabel: AkLocalizedText(en: 'CIDCO N-5', mr: 'सिडको एन-५', hi: 'सिडको एन-5'),
    serviceAreas: [
      AkLocalizedText(en: 'CIDCO N-5', mr: 'सिडको एन-५', hi: 'सिडको एन-5'),
      AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
    ],
    distanceKm: 11.0,
    availability: AkAvailability.notAvailable,
    verificationLevel: AkVerificationLevel.phoneVerified,
    experienceYears: 10,
    visitingCharge: 120,
    workingHours: AkLocalizedText(
      en: 'Mon–Sat · 9:00 AM – 6:30 PM',
      mr: 'सोम–शनि · सकाळी ९:०० – संध्या ६:३०',
      hi: 'सोम–शनि · सुबह 9:00 – शाम 6:30',
    ),
    services: [
      AkWorkerServiceCharge(
        subcategoryId: 'water_pump_repair',
        label: AkLocalizedText(en: 'Pump repair', mr: 'पंप दुरुस्ती', hi: 'पंप मरम्मत'),
        chargeType: AkChargeType.onInspection,
        isPrimary: true,
      ),
    ],
    workPhotoLabels: [
      AkLocalizedText(en: 'Borewell setup', mr: 'बोअरवेल फिटिंग', hi: 'बोरवेल फिटिंग'),
    ],
    callConsented: true,
    whatsappConsented: false,
    maskedPhonePreview: '+91 88XXX XX301',
  ),
  AkWorkerProfile(
    id: 'w-005',
    workerCode: 'AK-MH-000215',
    name: AkLocalizedText(en: 'Prakash More', mr: 'प्रकाश मोरे', hi: 'प्रकाश मोरे'),
    initials: 'PM',
    categoryId: 'painting',
    subcategoryIds: ['house_painter', 'wall_painting', 'putty_work', 'waterproofing'],
    primaryService: AkLocalizedText(
      en: 'House Painter',
      mr: 'घर रंगारी',
      hi: 'हाउस पेंटर',
    ),
    description: AkLocalizedText(
      en: 'Clean interior/exterior painting, wall putty and terrace waterproofing.',
      mr: 'स्वच्छ आतील व बाहेरील रंगकाम, पुट्टी आणि छत वॉटरप्रूफिंग.',
      hi: 'साफ़ आंतरिक व बाहरी पेंटिंग, पुट्टी और छत वॉटरप्रूफिंग।',
    ),
    villageId: 'v-waluj',
    villageLabel: AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
    serviceAreas: [
      AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
      AkLocalizedText(en: 'Paithan', mr: 'पैठण', hi: 'पैठण'),
    ],
    distanceKm: 3.0,
    availability: AkAvailability.available,
    verificationLevel: AkVerificationLevel.idChecked,
    experienceYears: 11,
    visitingCharge: 0,
    workingHours: AkLocalizedText(
      en: 'Mon–Sat · 8:30 AM – 6:30 PM',
      mr: 'सोम–शनि · सकाळी ८:३० – संध्या ६:३०',
      hi: 'सोम–शनि · सुबह 8:30 – शाम 6:30',
    ),
    services: [
      AkWorkerServiceCharge(
        subcategoryId: 'wall_painting',
        label: AkLocalizedText(en: 'Room painting', mr: 'खोली रंगकाम', hi: 'कमरा पेंटिंग'),
        chargeType: AkChargeType.onInspection,
        isPrimary: true,
      ),
    ],
    workPhotoLabels: [
      AkLocalizedText(en: 'Exterior repaint', mr: 'बाहेरील रंगकाम', hi: 'बाहरी पेंटिंग'),
      AkLocalizedText(en: 'Putty finish', mr: 'पुट्टी फिनिश', hi: 'पुट्टी फिनिश'),
    ],
    callConsented: true,
    whatsappConsented: true,
    maskedPhonePreview: '+91 96XXX XX552',
  ),
  AkWorkerProfile(
    id: 'w-006',
    workerCode: 'AK-MH-000241',
    name: AkLocalizedText(en: 'Vijay Gaikwad', mr: 'विजय गायकवाड', hi: 'विजय गायकवाड'),
    initials: 'VG',
    categoryId: 'carpentry',
    subcategoryIds: ['carpenter', 'door_repair', 'window_repair', 'furniture_repair'],
    primaryService: AkLocalizedText(en: 'Carpenter', mr: 'सुतार', hi: 'बढ़ई'),
    description: AkLocalizedText(
      en: 'Door/window alignment, lock fitting, cupboard hinges and wooden furniture repairs.',
      mr: 'दरवाजे-खिडक्या दुरुस्ती, कडी-कुलूप बसवणे आणि लाकडी फर्निचर दुरुस्ती.',
      hi: 'दरवाज़े-खिड़की मरम्मत, कब्जे, ताला फिटिंग और लकड़ी फर्नीचर मरम्मत।',
    ),
    villageId: 'v-waluj',
    villageLabel: AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
    serviceAreas: [
      AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
      AkLocalizedText(en: 'Gangapur', mr: 'गंगापूर', hi: 'गंगापुर'),
    ],
    distanceKm: 4.0,
    availability: AkAvailability.available,
    verificationLevel: AkVerificationLevel.phoneVerified,
    experienceYears: 9,
    visitingCharge: 100,
    workingHours: AkLocalizedText(
      en: 'Tue–Sun · 9:00 AM – 7:00 PM',
      mr: 'मंगळ–रवि · सकाळी ९:०० – संध्या ७:००',
      hi: 'मंगल–रवि · सुबह 9:00 – शाम 7:00',
    ),
    services: [
      AkWorkerServiceCharge(
        subcategoryId: 'door_repair',
        label: AkLocalizedText(en: 'Door alignment', mr: 'दरवाजा सेटिंग', hi: 'दरवाज़ा सेटिंग'),
        chargeType: AkChargeType.startingFrom,
        amount: 250,
        isPrimary: true,
      ),
    ],
    workPhotoLabels: [
      AkLocalizedText(en: 'Teak door frame', mr: 'सागवान चौकट', hi: 'सागौन चौखट'),
    ],
    callConsented: true,
    whatsappConsented: true,
    maskedPhonePreview: '+91 91XXX XX887',
  ),
  AkWorkerProfile(
    id: 'w-007',
    workerCode: 'AK-MH-000264',
    name: AkLocalizedText(en: 'Imran Shaikh', mr: 'इम्रान शेख', hi: 'इमरान शेख'),
    initials: 'IS',
    categoryId: 'vehicle',
    subcategoryIds: ['two_wheeler_mechanic', 'puncture_repair', 'tyre_services', 'battery_services'],
    primaryService: AkLocalizedText(
      en: 'Two-Wheeler Mechanic',
      mr: 'दुचाकी मेकॅनिक',
      hi: 'दोपहिया मैकेनिक',
    ),
    description: AkLocalizedText(
      en: 'Roadside bike puncture, battery jumpstart and regular two-wheeler servicing.',
      mr: 'रस्त्यावर पंक्चर दुरुस्ती, बॅटरी जम्पस्टार्ट आणि दुचाकी सर्व्हिसिंग.',
      hi: 'सड़क पर पंक्चर मरम्मत, बैटरी जंपस्टार्ट और दोपहिया सर्विसिंग।',
    ),
    villageId: 'v-waluj',
    villageLabel: AkLocalizedText(en: 'Waluj MIDC', mr: 'वाळूज एमआयडीसी', hi: 'वालूज एमआईडीसी'),
    serviceAreas: [
      AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
      AkLocalizedText(en: 'Waluj MIDC', mr: 'वाळूज एमआयडीसी', hi: 'वालूज एमआईडीसी'),
    ],
    distanceKm: 1.0,
    availability: AkAvailability.available,
    verificationLevel: AkVerificationLevel.idChecked,
    experienceYears: 7,
    visitingCharge: 80,
    workingHours: AkLocalizedText(
      en: 'Mon–Sun · 7:30 AM – 9:30 PM',
      mr: 'सोम–रवि · सकाळी ७:३० – रात्री ९:३०',
      hi: 'सोम–रवि · सुबह 7:30 – रात 9:30',
    ),
    services: [
      AkWorkerServiceCharge(
        subcategoryId: 'puncture_repair',
        label: AkLocalizedText(en: 'Tubeless puncture', mr: 'ट्युबलेस पंक्चर', hi: 'ट्यूबलेस पंक्चर'),
        chargeType: AkChargeType.fixed,
        amount: 60,
        isPrimary: true,
      ),
      AkWorkerServiceCharge(
        subcategoryId: 'two_wheeler_mechanic',
        label: AkLocalizedText(en: 'Full bike service', mr: 'पूर्ण गाडी सर्व्हिस', hi: 'पूरी बाइक सर्विस'),
        chargeType: AkChargeType.startingFrom,
        amount: 350,
      ),
    ],
    workPhotoLabels: [
      AkLocalizedText(en: 'Service bay', mr: 'सर्व्हिस केंद्र', hi: 'सर्विस केंद्र'),
    ],
    callConsented: true,
    whatsappConsented: true,
    maskedPhonePreview: '+91 93XXX XX114',
  ),
  AkWorkerProfile(
    id: 'w-008',
    workerCode: 'AK-MH-000289',
    name: AkLocalizedText(en: 'Sunita Bhosale', mr: 'सुनिता भोसले', hi: 'सुनीता भोसले'),
    initials: 'SB',
    categoryId: 'other',
    subcategoryIds: ['cleaning_services', 'home_appliance_repair'],
    primaryService: AkLocalizedText(
      en: 'Cleaning Services',
      mr: 'स्वच्छता सेवा',
      hi: 'सफाई सेवाएं',
    ),
    description: AkLocalizedText(
      en: 'Deep home, kitchen and festival cleaning team covering Waluj and CIDCO.',
      mr: 'वाळूज आणि सिडको परिसरात घर, स्वयंपाकघर आणि सणासुदीची डीप क्लिनिंग सेवा.',
      hi: 'वालूज और सिडको में घर, रसोई और त्योहारों की डीप क्लीनिंग सेवा।',
    ),
    villageId: 'v-waluj',
    villageLabel: AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
    serviceAreas: [
      AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
      AkLocalizedText(en: 'CIDCO N-5', mr: 'सिडको एन-५', hi: 'सिडको एन-5'),
    ],
    distanceKm: 6.0,
    availability: AkAvailability.available,
    verificationLevel: AkVerificationLevel.idChecked,
    experienceYears: 5,
    visitingCharge: 0,
    workingHours: AkLocalizedText(
      en: 'Mon–Sun · 8:00 AM – 6:00 PM',
      mr: 'सोम–रवि · सकाळी ८:०० – संध्या ६:००',
      hi: 'सोम–रवि · सुबह 8:00 – शाम 6:00',
    ),
    services: [
      AkWorkerServiceCharge(
        subcategoryId: 'cleaning_services',
        label: AkLocalizedText(en: 'Kitchen deep clean', mr: 'स्वयंपाकघर स्वच्छता', hi: 'रसोई सफाई'),
        chargeType: AkChargeType.startingFrom,
        amount: 600,
        isPrimary: true,
      ),
    ],
    workPhotoLabels: [
      AkLocalizedText(en: 'Kitchen cleanup', mr: 'स्वयंपाकघर काम', hi: 'रसोई कार्य'),
    ],
    // WhatsApp-only consent demo: Call button MUST be hidden!
    callConsented: false,
    whatsappConsented: true,
    maskedPhonePreview: '+91 90XXX XX702',
  ),
  AkWorkerProfile(
    id: 'w-009',
    workerCode: 'AK-MH-000310',
    name: AkLocalizedText(en: 'Nitin Patil', mr: 'नितीन पाटील', hi: 'नितिन पाटिल'),
    initials: 'NP',
    categoryId: 'other',
    subcategoryIds: ['ac_technician', 'refrigerator_technician', 'tv_repair'],
    primaryService: AkLocalizedText(
      en: 'AC Technician',
      mr: 'एसी तंत्रज्ञ',
      hi: 'एसी तकनीशियन',
    ),
    description: AkLocalizedText(
      en: 'AC servicing, cooling issue checks, fridge gas refill and LED TV repair.',
      mr: 'एसी सर्व्हिसिंग, फ्रिज गॅस रिफिल आणि एलईडी टीव्ही दुरुस्ती.',
      hi: 'एसी सर्विसिंग, फ्रिज गैस रिफिल और एलईडी टीवी मरम्मत।',
    ),
    villageId: 'v-paithan',
    villageLabel: AkLocalizedText(en: 'Paithan', mr: 'पैठण', hi: 'पैठण'),
    serviceAreas: [
      AkLocalizedText(en: 'Paithan', mr: 'पैठण', hi: 'पैठण'),
      AkLocalizedText(en: 'Waluj', mr: 'वाळूज', hi: 'वालूज'),
    ],
    distanceKm: 18.0,
    availability: AkAvailability.available,
    verificationLevel: AkVerificationLevel.phoneVerified,
    experienceYears: 6,
    visitingCharge: 200,
    workingHours: AkLocalizedText(
      en: 'Mon–Sat · 9:30 AM – 8:00 PM',
      mr: 'सोम–शनि · सकाळी ९:३० – रात्री ८:००',
      hi: 'सोम–शनि · सुबह 9:30 – रात 8:00',
    ),
    services: [
      AkWorkerServiceCharge(
        subcategoryId: 'ac_technician',
        label: AkLocalizedText(en: 'Split AC service', mr: 'स्प्लिट एसी सर्व्हिस', hi: 'स्प्लिट एसी सर्विस'),
        chargeType: AkChargeType.fixed,
        amount: 450,
        isPrimary: true,
      ),
    ],
    workPhotoLabels: [
      AkLocalizedText(en: 'AC outdoor unit', mr: 'एसी आउटडोअर युनिट', hi: 'एसी आउटडोर यूनिट'),
    ],
    callConsented: true,
    whatsappConsented: true,
    maskedPhonePreview: '+91 99XXX XX931',
    // Demonstrates WhatsApp-not-installed fallback to Call.
    whatsappInstalled: false,
  ),
  AkWorkerProfile(
    id: 'w-010',
    workerCode: 'AK-MH-000334',
    name: AkLocalizedText(en: 'Ashok Kale', mr: 'अशोक काळे', hi: 'अशोक काले'),
    initials: 'AK',
    categoryId: 'other',
    subcategoryIds: ['welder', 'mason', 'locksmith'],
    primaryService: AkLocalizedText(en: 'Welder', mr: 'वेल्डर', hi: 'वेल्डर'),
    description: AkLocalizedText(
      en: 'Iron gate welding, window grills, tin shed fabrication and minor masonry.',
      mr: 'लोखंडी गेट वेल्डिंग, खिडकी ग्रिल, पत्रा शेड आणि लहान गवंडी कामे.',
      hi: 'लोहे का गेट वेल्डिंग, खिड़की ग्रिल, टिन शेड और छोटे राजमिस्त्री कार्य।',
    ),
    villageId: 'v-pimpalgaon',
    villageLabel: AkLocalizedText(
      en: 'Pimpalgaon Baswant',
      mr: 'पिंपळगाव बसवंत',
      hi: 'पिंपलगांव बसवंत',
    ),
    serviceAreas: [
      AkLocalizedText(en: 'Pimpalgaon', mr: 'पिंपळगाव', hi: 'पिंपलगांव'),
      AkLocalizedText(en: 'Sinnar', mr: 'सिन्नर', hi: 'सिन्नर'),
    ],
    distanceKm: 22.0,
    availability: AkAvailability.available,
    verificationLevel: AkVerificationLevel.idChecked,
    experienceYears: 14,
    visitingCharge: 150,
    workingHours: AkLocalizedText(
      en: 'Mon–Sat · 8:00 AM – 6:30 PM',
      mr: 'सोम–शनि · सकाळी ८:०० – संध्या ६:३०',
      hi: 'सोम–शनि · सुबह 8:00 – शाम 6:30',
    ),
    services: [
      AkWorkerServiceCharge(
        subcategoryId: 'welder',
        label: AkLocalizedText(en: 'Gate & grill work', mr: 'गेट व ग्रिल काम', hi: 'गेट व ग्रिल कार्य'),
        chargeType: AkChargeType.onInspection,
        isPrimary: true,
      ),
    ],
    workPhotoLabels: [
      AkLocalizedText(en: 'Compound gate', mr: 'कंपाऊंड गेट', hi: 'कंपाउंड गेट'),
    ],
    callConsented: true,
    whatsappConsented: false,
    maskedPhonePreview: '+91 95XXX XX440',
  ),
];

AkServiceCategory? findCategoryById(String? id) {
  if (id == null) return null;
  for (final c in kServiceCategories) {
    if (c.id == id) return c;
  }
  return null;
}

AkSubcategory? findSubcategoryById(String? id) {
  if (id == null) return null;
  for (final c in kServiceCategories) {
    for (final s in c.subcategories) {
      if (s.id == id) return s;
    }
  }
  return null;
}

AkWorkerProfile? findWorkerById(String? id) {
  if (id == null) return null;
  for (final w in kMockWorkers) {
    if (w.id == id) return w;
  }
  return null;
}
