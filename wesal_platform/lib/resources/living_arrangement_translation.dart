class LivingArrangementTranslation {
  static String getTranslation(String language, String arrangement) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(arrangement);
      case 'en':
      default:
        return _getEnglishTranslation(arrangement);
    }
  }

  static String _getEnglishTranslation(String arrangement) {
    switch (arrangement) {
      case 'at_parents_house':
        return 'At my parents\' house';
      case 'havent_decided_yet':
        return 'Haven\'t decided yet';
      case 'at_parents_house_temporarily':
        return 'At my parents\' house temporarily';
      case 'in_my_own_house':
        return 'In my own house';
      default:
        return arrangement;
    }
  }

  static String _getArabicTranslation(String arrangement) {
    switch (arrangement) {
      case 'at_parents_house':
        return 'في منزل أهلي';
      case 'havent_decided_yet':
        return 'لم أقرر بعد';
      case 'at_parents_house_temporarily':
        return 'في منزل أهلي مؤقتاً';
      case 'in_my_own_house':
        return 'في منزلي الخاص';
      default:
        return arrangement;
    }
  }

  static List<String> getLivingArrangementOptions() {
    return ['at_parents_house', 'havent_decided_yet', 'at_parents_house_temporarily', 'in_my_own_house'];
  }
}






























