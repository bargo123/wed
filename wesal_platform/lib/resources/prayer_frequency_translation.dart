class PrayerFrequencyTranslation {
  static String getTranslation(String language, String frequency) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(frequency);
      case 'en':
      default:
        return _getEnglishTranslation(frequency);
    }
  }

  static String _getEnglishTranslation(String frequency) {
    switch (frequency) {
      case 'daily':
        return 'Daily';
      case 'weekly':
        return 'Weekly';
      case 'sometimes':
        return 'Sometimes';
      case 'never':
        return 'Never';
      default:
        return frequency;
    }
  }

  static String _getArabicTranslation(String frequency) {
    switch (frequency) {
      case 'daily':
        return 'يومياً';
      case 'weekly':
        return 'أسبوعياً';
      case 'sometimes':
        return 'أحياناً';
      case 'never':
        return 'أبداً';
      default:
        return frequency;
    }
  }

  static List<String> getPrayerFrequencyOptions() {
    return ['daily', 'weekly', 'sometimes', 'never'];
  }
}






