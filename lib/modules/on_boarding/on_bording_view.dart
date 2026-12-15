import 'package:evently_app_c21/core/config/constants/app_strings.dart';
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/widgets/app_button_widget.dart';
import 'package:evently_app_c21/l10n/app_localizations.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:provider/provider.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final local = AppLocalizations.of(context)!;
    final provider = Provider.of<SettingsProvider>(context);
    final isDark = provider.isDark();
    final isEn = provider.currentLanguage == 'en';

    final inactiveChipBg = isDark
        ? AppColors.scaffoldBackgroundDark
        : AppColors.white;
    final chipBorderColor = isDark ? AppColors.strokeDark : AppColors.stroke;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            spacing: 24,
            children: [
              Assets.images.eventlyLogo.image(
                height: 30,
                color: theme.primaryColor,
              ),
              isDark
                  ? Assets.images.onBoardingDarkImg.image()
                  : Assets.images.onBoardingImg.image(),
              Column(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    local.lets_start_title,
                    style: theme.textTheme.titleLarge,
                  ),
                  Text(local.lets_start_desc, style: theme.textTheme.bodyLarge),
                ],
              ),
              Row(
                children: [
                  Text(local.language, style: theme.textTheme.titleMedium),
                  const Spacer(),
                  Bounceable(
                    onTap: () => provider.setCurrentLanguage('en'),
                    child: Container(
                      height: 35,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 5.5,
                      ),
                      decoration: BoxDecoration(
                        color: isEn ? theme.primaryColor : inactiveChipBg,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isEn ? theme.primaryColor : chipBorderColor,
                        ),
                      ),
                      child: Text(
                        AppStrings.english,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isEn
                              ? AppColors.white
                              : (isDark ? AppColors.white : theme.primaryColor),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Bounceable(
                    onTap: () => provider.setCurrentLanguage('ar'),
                    child: Container(
                      height: 35,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 5.5,
                      ),
                      decoration: BoxDecoration(
                        color: !isEn ? theme.primaryColor : inactiveChipBg,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: !isEn ? theme.primaryColor : chipBorderColor,
                        ),
                      ),
                      child: Text(
                        AppStrings.arabic,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: !isEn
                              ? AppColors.white
                              : (isDark ? AppColors.white : theme.primaryColor),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(local.theme, style: theme.textTheme.titleMedium),
                  const Spacer(),
                  Bounceable(
                    onTap: () => provider.setCurrentTheme(ThemeMode.light),
                    child: Container(
                      height: 35,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: !isDark ? theme.primaryColor : inactiveChipBg,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: !isDark ? theme.primaryColor : chipBorderColor,
                        ),
                      ),
                      child: Assets.icons.sunIcn.svg(
                        colorFilter: ColorFilter.mode(
                          !isDark ? AppColors.white : theme.primaryColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Bounceable(
                    onTap: () => provider.setCurrentTheme(ThemeMode.dark),
                    child: Container(
                      height: 35,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isDark ? theme.primaryColor : inactiveChipBg,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isDark ? theme.primaryColor : chipBorderColor,
                        ),
                      ),
                      child: Assets.icons.moonIcn.svg(
                        colorFilter: ColorFilter.mode(
                          isDark ? AppColors.white : theme.primaryColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              AppButtonWidget(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutingNames.onBoardingIntro);
                },
                child: Text(
                  local.lets_start,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ).setHorizontalPadding(context, 16, enableMediaQuery: false),
        ),
      ),
    );
  }
}
