class IncomeLevelTranslation {
  static String getTranslation(String language, String level) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(level);
      case 'en':
      default:
        return _getEnglishTranslation(level);
    }
  }

  static String _getEnglishTranslation(String level) {
    switch (level) {
      case 'high':
        return 'High';
      case 'low':
        return 'Low';
      case 'average':
        return 'Average';
      default:
        return level;
    }
  }

  static String _getArabicTranslation(String level) {
    switch (level) {
      case 'high':
        return 'مرتفع';
      case 'low':
        return 'منخفض';
      case 'average':
        return 'متوسط';
      default:
        return level;
    }
  }

  static List<String> getIncomeLevelOptions() {
    return ['high', 'low', 'average'];
  }
}






























