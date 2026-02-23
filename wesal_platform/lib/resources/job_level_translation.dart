class JobLevelTranslation {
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
      case 'manager':
        return 'Manager';
      case 'employee':
        return 'Employee';
      case 'student':
        return 'Student';
      case 'unemployed':
        return 'Unemployed';
      case 'prefer_not_to_answer':
        return 'Prefer not to answer';
      default:
        return level;
    }
  }

  static String _getArabicTranslation(String level) {
    switch (level) {
      case 'manager':
        return 'مدير';
      case 'employee':
        return 'موظف';
      case 'student':
        return 'طالب';
      case 'unemployed':
        return 'عاطل عن العمل';
      case 'prefer_not_to_answer':
        return 'أفضل عدم الإجابة';
      default:
        return level;
    }
  }

  static List<String> getJobLevelOptions() {
    return ['manager', 'employee', 'student', 'unemployed', 'prefer_not_to_answer'];
  }
}






























