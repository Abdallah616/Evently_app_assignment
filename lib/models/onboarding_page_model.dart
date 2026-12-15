import 'package:evently_app_c21/core/config/constants/app_strings.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';

class OnboardingPageModel {
  final AssetGenImage lightImage;
  final AssetGenImage darkImage;
  final String title;
  final String description;

  const OnboardingPageModel({
    required this.lightImage,
    required this.darkImage,
    required this.title,
    required this.description,
  });

  static List<OnboardingPageModel> get pages => [
    OnboardingPageModel(
      lightImage: Assets.images.onboardingLight1,
      darkImage: Assets.images.onboardingDark1,
      title: AppStrings.onboardingTitle1,
      description: AppStrings.onboardingDesc1,
    ),
    OnboardingPageModel(
      lightImage: Assets.images.onboardingLight2,
      darkImage: Assets.images.onboardingDark2,
      title: AppStrings.onboardingTitle2,
      description: AppStrings.onboardingDesc2,
    ),
    OnboardingPageModel(
      lightImage: Assets.images.onboardingLight3,
      darkImage: Assets.images.onboardingDark3,
      title: AppStrings.onboardingTitle3,
      description: AppStrings.onboardingDesc3,
    ),
  ];
}
