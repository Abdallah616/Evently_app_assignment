import 'package:evently_app_c21/core/services/shared_preferences_service.dart';
import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  static const String _themeKey = "theme";
  static const String _langKey = "language";
  String currentLanguage = SharedPreferencesService.language;
  ThemeMode currentTheme = SharedPreferencesService.isDarkMode
      ? ThemeMode.dark
      : ThemeMode.light;

  Future<void> setCurrentLanguage(String newLocal) async {
    if (currentLanguage == newLocal) return;

    currentLanguage = newLocal;
    await SharedPreferencesService.setLanguage(newLocal);
    notifyListeners();
  }

  Future<void> setCurrentTheme(ThemeMode newTheme) async {
    if (currentTheme == newTheme) return;

    currentTheme = newTheme;
    await SharedPreferencesService.setDarkMode(newTheme == ThemeMode.dark);
    notifyListeners();
  }

  bool isDark() => currentTheme == ThemeMode.dark;
}
