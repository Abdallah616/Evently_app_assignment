import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppThemeManager {
  static ThemeData get lightTheme => ThemeData(primaryColor: AppColors.primary);

  static ThemeData get darkTheme =>
      ThemeData(primaryColor: AppColors.primaryDark);
}
