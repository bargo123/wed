class ReproductionAfterMarriageTranslation {
  static String getTranslation(String language, String reproduction) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(reproduction);
      case 'en':
      default:
        return _getEnglishTranslation(reproduction);
    }
  }

  static String _getEnglishTranslation(String reproduction) {
    switch (reproduction) {
      case 'after_at_least_two_years':
        return 'After at least three years';
      case 'as_soon_as_possible':
        return 'As soon as possible';
      case 'do_not_want_children':
        return 'Do not want children';
      case 'depending_on_circumstances':
        return 'Depending on circumstances';
      default:
        return reproduction;
    }
  }

  static String _getArabicTranslation(String reproduction) {
    switch (reproduction) {
      case 'after_at_least_two_years':
        return 'بعد ثلاثة سنوات على الأقل';
      case 'as_soon_as_possible':
        return 'في أقرب وقت';
      case 'do_not_want_children':
        return 'لا أريد الإنجاب';
      case 'depending_on_circumstances':
        return 'حسب الظروف';
      default:
        return reproduction;
    }
  }

  static List<String> getReproductionAfterMarriageOptions() {
    return ['after_at_least_two_years', 'as_soon_as_possible', 'do_not_want_children', 'depending_on_circumstances'];
  }
}






