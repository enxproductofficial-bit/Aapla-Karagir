import 'package:flutter/material.dart';

/// Worker availability state in Phase 1 (MVP).
/// NOTE: "Busy" status and weekly schedule are strictly Phase 2 and omitted here.
enum AkAvailability {
  available,
  notAvailable,
}

/// Verification level per SRS 12.4 (proposed OD-05).
/// Badge confirms identity checks only — NOT quality of work.
enum AkVerificationLevel {
  none,
  phoneVerified,
  idChecked,
}

/// Worker profile lifecycle states per SRS 12.4.
enum AkProfileStatus {
  draft,
  pending,
  changesRequested,
  approved,
  rejected,
  paused,
  suspended,
}

enum AkUserRole {
  customer,
  worker,
}

enum AkChargeType {
  fixed,
  startingFrom,
  onInspection,
}

/// Action deferred until after login (SRS 12.5: browsing needs no login).
enum AkPendingActionType {
  call,
  whatsapp,
  favourite,
  report,
}

enum AkReportReason {
  fraud,
  misbehaviour,
  overcharging,
  poorWork,
  wrongProfile,
  privacy,
  other,
}

class AkPendingAction {
  const AkPendingAction({
    required this.type,
    required this.workerId,
  });

  final AkPendingActionType type;
  final String workerId;
}

class AkLocalizedText {
  const AkLocalizedText({
    required this.en,
    required this.mr,
    required this.hi,
  });

  final String en;
  final String mr;
  final String hi;

  String of(Locale locale) {
    switch (locale.languageCode) {
      case 'mr':
        return mr;
      case 'hi':
        return hi;
      default:
        return en;
    }
  }
}

/// Category tile data model (legacy gallery helper + full SRS 12.2 model).
class AkCategoryItem {
  const AkCategoryItem({
    required this.id,
    required this.labelKey,
    required this.icon,
  });

  final String id;
  final String labelKey;
  final IconData icon;
}

class AkSubcategory {
  const AkSubcategory({
    required this.id,
    required this.categoryId,
    required this.name,
    this.keywords = const [],
  });

  final String id;
  final String categoryId;
  final AkLocalizedText name;
  final List<String> keywords;
}

class AkServiceCategory {
  const AkServiceCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.subcategories,
  });

  final String id;
  final AkLocalizedText name;
  final IconData icon;
  final List<AkSubcategory> subcategories;
}

class AkVillage {
  const AkVillage({
    required this.id,
    required this.lgdCode,
    required this.pincode,
    required this.talukaId,
    required this.districtId,
    required this.stateId,
    required this.name,
    required this.talukaName,
    required this.districtName,
    required this.stateName,
  });

  final String id;
  final int lgdCode;
  final String pincode;
  final String talukaId;
  final String districtId;
  final String stateId;
  final AkLocalizedText name;
  final AkLocalizedText talukaName;
  final AkLocalizedText districtName;
  final AkLocalizedText stateName;

  String displayLabel(Locale locale) => '${name.of(locale)} ($pincode)';
}

/// Public-safe worker summary card model.
/// Strictly omits full address, DOB, gender, and exact coordinates (SRS 13.3).
class AkWorkerCardData {
  const AkWorkerCardData({
    required this.id,
    required this.workerCode,
    required this.name,
    required this.primaryService,
    required this.villageLabel,
    required this.distanceKm,
    required this.availability,
    required this.verificationLevel,
    required this.experienceYears,
    required this.visitingCharge,
    this.callConsented = true,
    this.whatsappConsented = true,
    this.photoInitials,
  });

  final String id;
  final String workerCode;
  final String name;
  final String primaryService;
  final String villageLabel;
  final double distanceKm;
  final AkAvailability availability;
  final AkVerificationLevel verificationLevel;
  final int experienceYears;
  final int visitingCharge;
  final bool callConsented;
  final bool whatsappConsented;
  final String? photoInitials;
}

class AkWorkerServiceCharge {
  const AkWorkerServiceCharge({
    required this.subcategoryId,
    required this.label,
    required this.chargeType,
    this.amount,
    this.isPrimary = false,
  });

  final String subcategoryId;
  final AkLocalizedText label;
  final AkChargeType chargeType;
  final int? amount;
  final bool isPrimary;
}

/// Public-safe full worker profile for Customer discovery (SRS 13.3).
/// NEVER includes full address, DOB, gender, exact coordinates, or ID docs.
class AkWorkerProfile {
  const AkWorkerProfile({
    required this.id,
    required this.workerCode,
    required this.name,
    required this.initials,
    required this.categoryId,
    required this.subcategoryIds,
    required this.primaryService,
    required this.description,
    required this.villageId,
    required this.villageLabel,
    required this.serviceAreas,
    required this.distanceKm,
    required this.availability,
    required this.verificationLevel,
    required this.experienceYears,
    required this.visitingCharge,
    required this.workingHours,
    required this.services,
    required this.workPhotoLabels,
    required this.callConsented,
    required this.whatsappConsented,
    required this.maskedPhonePreview,
    this.whatsappInstalled = true,
  });

  final String id;
  final String workerCode;
  final AkLocalizedText name;
  final String initials;
  final String categoryId;
  final List<String> subcategoryIds;
  final AkLocalizedText primaryService;
  final AkLocalizedText description;
  final String villageId;
  final AkLocalizedText villageLabel;
  final List<AkLocalizedText> serviceAreas;
  final double distanceKm;
  final AkAvailability availability;
  final AkVerificationLevel verificationLevel;
  final int experienceYears;
  final int visitingCharge;
  final AkLocalizedText workingHours;
  final List<AkWorkerServiceCharge> services;
  final List<AkLocalizedText> workPhotoLabels;
  final bool callConsented;
  final bool whatsappConsented;
  final String maskedPhonePreview;
  final bool whatsappInstalled;

  AkWorkerCardData toCard(Locale locale) {
    return AkWorkerCardData(
      id: id,
      workerCode: workerCode,
      name: name.of(locale),
      primaryService: primaryService.of(locale),
      villageLabel: villageLabel.of(locale),
      distanceKm: distanceKm,
      availability: availability,
      verificationLevel: verificationLevel,
      experienceYears: experienceYears,
      visitingCharge: visitingCharge,
      callConsented: callConsented,
      whatsappConsented: whatsappConsented,
      photoInitials: initials,
    );
  }
}

class AkSubmittedReport {
  const AkSubmittedReport({
    required this.ticketNo,
    required this.workerId,
    required this.reason,
    required this.details,
    required this.createdAt,
  });

  final String ticketNo;
  final String workerId;
  final AkReportReason reason;
  final String details;
  final DateTime createdAt;
}
