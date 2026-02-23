import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:preferences/preferences.dart';

class LanguagePreferenceManager extends ChangeNotifier {
  static const String _languageKey = 'selected_language';
  final WesalPreferences _preferences;
  String _currentLanguage = 'en';
  bool _isInitialized = false;

  LanguagePreferenceManager(this._preferences) {
    _initializeLanguage();
  }

  String get currentLanguage => _currentLanguage;
  bool get isInitialized => _isInitialized;

  Future<void> _initializeLanguage() async {
    final savedLanguage = _preferences.getValue(_languageKey, '');
    
    if (savedLanguage.isNotEmpty) {
      _currentLanguage = savedLanguage;
    } else {
      // If no saved language, detect from phone locale
      _currentLanguage = _detectPhoneLanguage();
    }
    
    _isInitialized = true;
    notifyListeners();
  }
  
  Future<String> getCurrentLanguage() async {
    if (!_isInitialized) {
      await _initializeLanguage();
    }
    return _currentLanguage;
  }
  
  Future<void> setLanguage(String languageCode) async {
    await _preferences.setValue(_languageKey, languageCode);
    _currentLanguage = languageCode;
    notifyListeners();
  }
  
  static String _detectPhoneLanguage() {
    return "ar";
  }
  
  static String getLanguageDisplayName(String languageCode) {
    switch (languageCode) {
      case 'ar':
        return 'العربية';
      case 'en':
      default:
        return 'English';
    }
  }
}
