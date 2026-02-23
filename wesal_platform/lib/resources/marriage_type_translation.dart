class MarriageTypeTranslation {
  static String getTranslation(String language, String type) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(type);
      case 'en':
      default:
        return _getEnglishTranslation(type);
    }
  }

  static String _getEnglishTranslation(String type) {
    switch (type) {
      case 'civil':
        return 'Civil';
      case 'traditional':
        return 'Traditional';
      case 'misyar':
        return 'Misyar';
      case 'polygamy':
        return 'Polygamy';
      case 'does_not_matter':
        return 'Does not matter';
      default:
        return type;
    }
  }

  static String _getArabicTranslation(String type) {
    switch (type) {
      case 'civil':
        return 'مدني';
      case 'traditional':
        return 'عادي';
      case 'misyar':
        return 'مسيار';
      case 'polygamy':
        return 'تعدد';
      case 'does_not_matter':
        return 'لا يهمني';
      default:
        return type;
    }
  }

  static List<String> getMarriageTypeOptions() {
    return ['civil', 'traditional', 'misyar', 'polygamy', 'does_not_matter'];
  }
}






























