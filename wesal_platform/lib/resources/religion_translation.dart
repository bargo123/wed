class ReligionTranslation {
  static String getTranslation(String language, String religion) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(religion);
      case 'en':
      default:
        return _getEnglishTranslation(religion);
    }
  }

  static String _getEnglishTranslation(String religion) {
    switch (religion) {
      case 'muslim':
        return 'Muslim';
      case 'christian':
        return 'Christian';
      default:
        return religion;
    }
  }

  static String _getArabicTranslation(String religion) {
    switch (religion) {
      case 'muslim':
        return 'مسلم';
      case 'christian':
        return 'مسيحي';
      default:
        return religion;
    }
  }

  static List<String> getReligionOptions() {
    return ['muslim', 'christian'];
  }
}






























