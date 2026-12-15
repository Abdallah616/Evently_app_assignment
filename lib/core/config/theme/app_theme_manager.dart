import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

abstract class AppThemeManager {
  static ThemeData get lightTheme => ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.scaffoldBackground,
    appBarTheme: AppBarThemeData(
      backgroundColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.disabled,
      selectedLabelStyle: TextStyle(
        fontFamily: "Poppins",
        fontSize: 12,
        color: AppColors.primary,
        fontWeight: FontWeight.w400,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: "Poppins",
        fontSize: 12,
        color: AppColors.disabled,
        fontWeight: FontWeight.w400,
      ),
      unselectedIconTheme: IconThemeData(color: AppColors.disabled),
      selectedIconTheme: IconThemeData(color: AppColors.primary),
    ),
    textTheme: TextTheme(
      headlineSmall: TextStyle(
        fontFamily: "Poppins",
        color: AppColors.primary,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        fontFamily: "Poppins",
        color: AppColors.mainTextColor,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        fontFamily: "Poppins",
        fontSize: 18,
        color: AppColors.primary,
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(
        fontFamily: "Poppins",
        color: AppColors.secTextColor,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.2,
      ),
      bodyMedium: TextStyle(
        fontFamily: "Poppins",
        color: AppColors.secTextColor,
        fontWeight: FontWeight.w500,
      ),
      bodySmall: TextStyle(
        fontFamily: "Poppins",
        color: AppColors.secTextColor,
        fontWeight: FontWeight.w400,
      ),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    primaryColor: AppColors.primaryDark,
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundDark,
    appBarTheme: AppBarThemeData(
      backgroundColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.scaffoldBackgroundDark,
      selectedItemColor: AppColors.primaryDark,
      unselectedItemColor: AppColors.disabled,

      selectedLabelStyle: TextStyle(
        fontFamily: "Poppins",
        fontSize: 12,
        color: AppColors.primaryDark,
        fontWeight: FontWeight.w400,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: "Poppins",
        fontSize: 12,
        color: AppColors.disabled,
        fontWeight: FontWeight.w400,
      ),
    ),
    textTheme: TextTheme(
      headlineSmall: TextStyle(
        fontFamily: "Poppins",
        color: AppColors.primaryDark,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        fontFamily: "Poppins",
        color: AppColors.mainTextColorDark,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        fontFamily: "Poppins",
        fontSize: 18,
        color: AppColors.primaryDark,
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(
        fontFamily: "Poppins",
        color: AppColors.secTextColorDark,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: TextStyle(
        fontFamily: "Poppins",
        color: AppColors.secTextColorDark,
        fontWeight: FontWeight.w500,
      ),
      bodySmall: TextStyle(
        fontFamily: "Poppins",
        color: AppColors.secTextColorDark,
        fontWeight: FontWeight.w400,
      ),
    ),
  );
}
