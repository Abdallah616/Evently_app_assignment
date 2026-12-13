import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  String currentLanguage = "en";
  ThemeMode currentTheme = ThemeMode.light;

  void setCurrentLanguage(String newLocal) {
    if (currentLanguage == newLocal) return;

    currentLanguage = newLocal;
    notifyListeners();
  }

  void setCurrentTheme(ThemeMode newTheme) {
    if (currentTheme == newTheme) return;

    currentTheme = newTheme;
    notifyListeners();
  }

  bool isDark() => currentTheme == ThemeMode.dark;
}
