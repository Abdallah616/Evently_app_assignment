import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPreferencesService {
  static late SharedPreferences _prefs;

  static const String _onboardingKey = 'is_onboarding_completed';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> setOnboardingCompleted(bool value) async {
    await _prefs.setBool(_onboardingKey, value);
  }

  static bool get isOnboardingCompleted =>
      _prefs.getBool(_onboardingKey) ?? false;
}
