class EducationalLevelTranslation {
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
      case 'high_school_diploma':
        return 'High School Diploma';
      case 'bachelors_degree':
        return 'Bachelor\'s Degree';
      case 'masters_degree':
        return 'Master\'s Degree';
      case 'phd':
        return 'Ph.D. (Doctor of Philosophy)';
      default:
        return level;
    }
  }

  static String _getArabicTranslation(String level) {
    switch (level) {
      case 'high_school_diploma':
        return 'شهادة الثانوية العامة';
      case 'bachelors_degree':
        return 'شهادة البكالوريوس';
      case 'masters_degree':
        return 'شهادة الماجستير';
      case 'phd':
        return 'درجة الدكتوراه';
      default:
        return level;
    }
  }

  static List<String> getEducationalLevelOptions() {
    return ['high_school_diploma', 'bachelors_degree', 'masters_degree', 'phd'];
  }
}






























