class MaritalStatusTranslation {
  static String getTranslation(String language, String status) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(status);
      case 'en':
      default:
        return _getEnglishTranslation(status);
    }
  }

  static String _getEnglishTranslation(String status) {
    switch (status) {
      case 'single':
        return 'Single';
      case 'married':
        return 'Married';
      case 'divorced':
        return 'Divorced';
      case 'widowed':
        return 'Widowed';
      default:
        return status;
    }
  }

  static String _getArabicTranslation(String status) {
    switch (status) {
      case 'single':
        return 'أعزب/عزباء';
      case 'married':
        return 'متزوج/متزوجة';
      case 'divorced':
        return 'مطلق/مطلقة';
      case 'widowed':
        return 'أرمل/أرملة';
      default:
        return status;
    }
  }

  static List<String> getMaritalStatusOptions() {
    return ['single', 'married', 'divorced', 'widowed'];
  }
}
