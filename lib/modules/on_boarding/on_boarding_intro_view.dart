import 'package:evently_app_c21/core/config/constants/app_strings.dart';
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/services/shared_preferences_service.dart';
import 'package:evently_app_c21/core/widgets/app_button_widget.dart';
import 'package:evently_app_c21/main.dart';
import 'package:evently_app_c21/models/onboarding_page_model.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:provider/provider.dart';

class OnBoardingIntroView extends StatefulWidget {
  const OnBoardingIntroView({super.key});

  @override
  _OnBoardingIntroViewState createState() => _OnBoardingIntroViewState();
}

class _OnBoardingIntroViewState extends State<OnBoardingIntroView> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _goToLogin() async {
    await SharedPreferencesService.setOnboardingCompleted(true);
    navigatorKey.currentState!.pushNamedAndRemoveUntil(
      AppRoutingNames.login,
      (route) => false,
    );
  }

  void _onNext(int totalPages) {
    if (_currentIndex < totalPages - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _goToLogin();
    }
  }

  void _onBack() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = Provider.of<SettingsProvider>(context).isDark();
    final pages = OnboardingPageModel.pages;
    final currentPage = pages[_currentIndex];
    final isFirstPage = _currentIndex == 0;
    final isLastPage = _currentIndex == pages.length - 1;

    final chipBg = isDark ? AppColors.scaffoldBackgroundDark : AppColors.white;
    final chipBorder = isDark ? AppColors.strokeDark : AppColors.stroke;
    final chipForeground = isDark ? AppColors.white : AppColors.primary;

    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: 20,
          children: [
            SizedBox(
              height: 40,
              child: Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: isFirstPage
                          ? const SizedBox.shrink()
                          : Bounceable(
                              onTap: _onBack,
                              child: Container(
                                width: 32,
                                height: 32,
                                alignment: .center,
                                decoration: BoxDecoration(
                                  color: chipBg,
                                  borderRadius: .circular(10),
                                  border: .all(color: chipBorder),
                                ),
                                child: Assets.icons.arrowLeftIcn.svg(
                                  colorFilter: .mode(chipForeground, .srcIn),
                                ),
                              ),
                            ),
                    ),
                  ),
                  Assets.images.eventlyLogo.image(
                    height: 28,
                    color: theme.primaryColor,
                  ),
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: isLastPage
                          ? const SizedBox.shrink()
                          : Bounceable(
                              onTap: _goToLogin,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: chipBg,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: chipBorder),
                                ),
                                child: Text(
                                  AppStrings.skip,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: chipForeground,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final slide = pages[index];
                  final image = isDark ? slide.darkImage : slide.lightImage;
                  return image.image(fit: .contain);
                },
              ),
            ),
            Row(
              mainAxisAlignment: .center,
              children: List.generate(pages.length, (index) {
                final isActive = index == _currentIndex;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: .symmetric(horizontal: 5),
                  width: isActive ? 22 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: isActive
                        ? theme.primaryColor
                        : (isDark ? AppColors.white : AppColors.disabled),
                    borderRadius: .circular(30),
                  ),
                );
              }),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Column(
                key: ValueKey(_currentIndex),
                crossAxisAlignment: .start,
                spacing: 8,
                children: [
                  Text(currentPage.title, style: theme.textTheme.titleLarge),
                  Text(
                    currentPage.description,
                    style: theme.textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
            AppButtonWidget(
              onPressed: () => _onNext(pages.length),
              child: Text(
                isLastPage ? AppStrings.getStarted : AppStrings.next,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ).setHorizontalPadding(context, 16, enableMediaQuery: false),
      ),
    );
  }
}
