class PreferredLanguageTranslation {
  static String getTranslation(String language, String preferredLanguage) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(preferredLanguage);
      case 'en':
      default:
        return _getEnglishTranslation(preferredLanguage);
    }
  }

  static String _getEnglishTranslation(String preferredLanguage) {
    switch (preferredLanguage) {
      case 'english':
        return 'English';
      case 'arabic':
        return 'Arabic';
      default:
        return preferredLanguage;
    }
  }

  static String _getArabicTranslation(String preferredLanguage) {
    switch (preferredLanguage) {
      case 'english':
        return 'الإنجليزية';
      case 'arabic':
        return 'العربية';
      default:
        return preferredLanguage;
    }
  }

  static List<String> getPreferredLanguageOptions() {
    return ['english', 'arabic'];
  }
}






























