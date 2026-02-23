class SmokingTranslation {
  static String getTranslation(String language, String smoking) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(smoking);
      case 'en':
      default:
        return _getEnglishTranslation(smoking);
    }
  }

  static String _getEnglishTranslation(String smoking) {
    switch (smoking) {
      case 'smoker':
        return 'Smoker';
      case 'non_smoker':
        return 'Non-smoker';
      default:
        return smoking;
    }
  }

  static String _getArabicTranslation(String smoking) {
    switch (smoking) {
      case 'smoker':
        return 'مدخن';
      case 'non_smoker':
        return 'غير مدخن';
      default:
        return smoking;
    }
  }

  static List<String> getSmokingOptions() {
    return ['smoker', 'non_smoker'];
  }
}






























