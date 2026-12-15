import 'package:evently_app_c21/core/config/constants/app_strings.dart';
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/firebase_utils/firebase_auth_service.dart';
import 'package:evently_app_c21/main.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsProvider = Provider.of<SettingsProvider>(context);
    final isDark = settingsProvider.isDark();

    final user = FirebaseAuth.instance.currentUser;
    final userName =
        (user?.displayName != null && user!.displayName!.trim().isNotEmpty)
        ? user.displayName!
        : (user?.email?.split('@').first ?? AppStrings.user);
    final userEmail = user?.email ?? '';

    final cardBg = isDark ? AppColors.scaffoldBackgroundDark : AppColors.white;
    final cardBorder = isDark ? AppColors.strokeDark : AppColors.stroke;
    final titleColor = isDark ? AppColors.white : AppColors.mainTextColor;
    final subtitleColor = isDark ? Colors.white70 : AppColors.secTextColor;
    final accentBlue = isDark ? const Color(0xFF3B71FE) : AppColors.primary;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 32),

            Center(
              child: Container(
                width: 112,
                height: 112,
                decoration: const BoxDecoration(
                  color: Color(0xFF002D8A),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text(
                  AppStrings.route,
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              userName,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                color: titleColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              userEmail,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: subtitleColor),
            ),
            const SizedBox(height: 32),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: cardBorder),
              ),
              child: Row(
                children: [
                  Text(
                    AppStrings.darkMode,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: titleColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  CupertinoSwitch(
                    value: isDark,
                    activeTrackColor: accentBlue,
                    onChanged: (value) {
                      settingsProvider.setCurrentTheme(
                        value ? ThemeMode.dark : ThemeMode.light,
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            /// Language Card
            Bounceable(
              onTap: () => _showLanguageBottomSheet(context, settingsProvider),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cardBorder),
                ),
                child: Row(
                  children: [
                    Text(
                      AppStrings.language,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: titleColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 18,
                      color: accentBlue,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            Bounceable(
              onTap: () async {
                EasyLoading.show();
                await FirebaseAuthService.signOut();
                EasyLoading.dismiss();

                navigatorKey.currentState!.pushNamedAndRemoveUntil(
                  AppRoutingNames.login,
                  (route) => false,
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cardBorder),
                ),
                child: Row(
                  children: [
                    Text(
                      AppStrings.logout,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: titleColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.logout_rounded,
                      size: 22,
                      color: Color(0xFFFF3B30),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ).setHorizontalPadding(context, 16, enableMediaQuery: false),
      ),
    );
  }

  void _showLanguageBottomSheet(
    BuildContext context,
    SettingsProvider settingsProvider,
  ) {
    final theme = Theme.of(context);
    final isDark = settingsProvider.isDark();
    final currentLocale = Localizations.localeOf(context).languageCode;
    final sheetBg = isDark ? AppColors.scaffoldBackgroundDark : AppColors.white;
    final textColor = isDark ? AppColors.white : AppColors.mainTextColor;
    final accentBlue = isDark ? const Color(0xFF3B71FE) : AppColors.primary;

    showModalBottomSheet(
      context: context,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              Text(
                AppStrings.selectLanguage,
                style: theme.textTheme.titleLarge?.copyWith(color: textColor),
              ),
              const SizedBox(height: 4),
              _LanguageOptionTile(
                label: AppStrings.english,
                isSelected: currentLocale == 'en',
                accentColor: accentBlue,
                textColor: textColor,
                onTap: () {
                  settingsProvider.setCurrentLanguage('en');
                  Navigator.pop(sheetContext);
                },
              ),
              _LanguageOptionTile(
                label: AppStrings.arabic,
                isSelected: currentLocale == 'ar',
                accentColor: accentBlue,
                textColor: textColor,
                onTap: () {
                  settingsProvider.setCurrentLanguage('ar');
                  Navigator.pop(sheetContext);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LanguageOptionTile extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color accentColor;
  final Color textColor;
  final VoidCallback onTap;

  const _LanguageOptionTile({
    required this.label,
    required this.isSelected,
    required this.accentColor,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? accentColor : AppColors.stroke,
          ),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: isSelected ? accentColor : textColor,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
            const Spacer(),
            if (isSelected)
              Icon(Icons.check_rounded, color: accentColor, size: 22),
          ],
        ),
      ),
    );
  }
}
