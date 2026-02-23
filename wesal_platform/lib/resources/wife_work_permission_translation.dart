class WifeWorkPermissionTranslation {
  static String getTranslation(String language, String permission) {
    switch (language) {
      case 'ar':
        return _getArabicTranslation(permission);
      case 'en':
      default:
        return _getEnglishTranslation(permission);
    }
  }

  static String _getEnglishTranslation(String permission) {
    switch (permission) {
      case 'yes':
        return 'Yes';
      case 'no':
        return 'No';
      case 'depending_on_circumstances':
        return 'Depending on circumstances';
      case 'yes_but_from_home':
        return 'Yes but from home';
      default:
        return permission;
    }
  }

  static String _getArabicTranslation(String permission) {
    switch (permission) {
      case 'yes':
        return 'نعم';
      case 'no':
        return 'لا';
      case 'depending_on_circumstances':
        return 'حسب الظروف';
      case 'yes_but_from_home':
        return 'نعم ولكن من المنزل';
      default:
        return permission;
    }
  }

  static List<String> getWifeWorkPermissionOptions() {
    return ['yes', 'no', 'depending_on_circumstances', 'yes_but_from_home'];
  }
}






























