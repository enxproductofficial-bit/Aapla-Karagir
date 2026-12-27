/// Field validation helpers matching SRS Section 12.4 verbatim.
abstract final class AkValidators {
  /// 10-digit Indian mobile number starting with 6, 7, 8, or 9.
  static bool isValidMobile(String value) {
    return RegExp(r'^[6-9]\d{9}$').hasMatch(value.trim());
  }

  /// 3 to 80 characters; Devanagari or Latin letters, spaces and . ' -
  static bool isValidFullName(String value) {
    final trimmed = value.trim();
    if (trimmed.length < 3 || trimmed.length > 80) return false;
    return RegExp(r"^[\u0900-\u097Fa-zA-Z\s.'-]+$").hasMatch(trimmed);
  }

  /// 6-digit Indian PIN code, cannot start with 0.
  static bool isValidPin(String value) {
    return RegExp(r'^[1-9]\d{5}$').hasMatch(value.trim());
  }

  /// Optional DOB: if provided, age must be 18 to 80 years inclusive.
  static int? calculateAgeYears(DateTime dob, {DateTime? now}) {
    final today = now ?? DateTime.now();
    var age = today.year - dob.year;
    final hadBirthday = (today.month > dob.month) ||
        (today.month == dob.month && today.day >= dob.day);
    if (!hadBirthday) age--;
    return age;
  }

  static bool isValidDob(DateTime dob, {DateTime? now}) {
    final age = calculateAgeYears(dob, now: now);
    return age != null && age >= 18 && age <= 80;
  }

  /// Years of experience: whole number 0 to 60; not more than age - 14 if DOB given.
  static bool isValidExperience(int years, {DateTime? dob}) {
    if (years < 0 || years > 60) return false;
    if (dob != null) {
      final age = calculateAgeYears(dob);
      if (age != null && years > (age - 14)) return false;
    }
    return true;
  }

  /// Full address (private): 10 to 250 characters.
  static bool isValidAddress(String value) {
    final len = value.trim().length;
    return len >= 10 && len <= 250;
  }

  /// Visiting charge: ₹0 to ₹5,000 (0 shows as free).
  static bool isValidVisitingCharge(int? value) {
    return value != null && value >= 0 && value <= 5000;
  }

  /// Service charge: optional, ₹0 to ₹100,000.
  static bool isValidServiceCharge(int? value) {
    if (value == null) return true;
    return value >= 0 && value <= 100000;
  }

  /// Description: optional, <= 500 chars; blocks phone numbers and links.
  static bool containsPhoneOrLink(String value) {
    final hasLink = RegExp(
      r'(https?://|www\.|\.[a-z]{2,4}/|wa\.me|t\.me)',
      caseSensitive: false,
    ).hasMatch(value);
    final digitsOnly = value.replaceAll(RegExp(r'[\s\-()+.]'), '');
    final hasLongNumber = RegExp(r'\d{10,}').hasMatch(digitsOnly);
    return hasLink || hasLongNumber;
  }

  static bool isValidDescription(String value) {
    final trimmed = value.trim();
    if (trimmed.length > 500) return false;
    if (containsPhoneOrLink(trimmed)) return false;
    return true;
  }

  /// Blocks accidental entry of a full 12-digit Aadhaar number (SRS 12.4).
  static bool containsFullAadhaar(String value) {
    final digitsOnly = value.replaceAll(RegExp(r'[\s\-]'), '');
    return RegExp(r'\d{12}').hasMatch(digitsOnly);
  }
}
