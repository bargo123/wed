class TribeMembershipTranslation {
  static String getTranslation(String language, String membership) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(membership);
      case 'en':
      default:
        return _getEnglishTranslation(membership);
    }
  }

  static String _getEnglishTranslation(String membership) {
    switch (membership) {
      case 'yes':
        return 'Yes';
      case 'no':
        return 'No';
      default:
        return membership;
    }
  }

  static String _getArabicTranslation(String membership) {
    switch (membership) {
      case 'yes':
        return 'نعم';
      case 'no':
        return 'لا';
      default:
        return membership;
    }
  }

  static List<String> getTribeMembershipOptions() {
    return ['yes', 'no'];
  }
}






























