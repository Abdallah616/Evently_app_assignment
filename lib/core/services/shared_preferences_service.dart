import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPreferencesService {
  static late SharedPreferences _prefs;

  static const String _onboardingKey = 'is_onboarding_completed';
  static const String _isDarkKey = 'is_dark_mode';
  static const String _languageKey = 'language';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> setOnboardingCompleted(bool value) async {
    await _prefs.setBool(_onboardingKey, value);
  }

  static bool get isOnboardingCompleted =>
      _prefs.getBool(_onboardingKey) ?? false;

  static Future<void> setDarkMode(bool value) async {
    await _prefs.setBool(_isDarkKey, value);
  }

  static bool get isDarkMode => _prefs.getBool(_isDarkKey) ?? false;

  static Future<void> setLanguage(String value) async {
    await _prefs.setString(_languageKey, value);
  }

  static String get language => _prefs.getString(_languageKey) ?? 'en';
}
