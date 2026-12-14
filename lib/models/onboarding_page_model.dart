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
      title: 'Find Events That Inspire You',
      description: "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.",
    ),
    OnboardingPageModel(
      lightImage: Assets.images.onboardingLight2,
      darkImage: Assets.images.onboardingDark2,
      title: 'Effortless Event Planning',
      description: "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we've got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.",
    ),
    OnboardingPageModel(
      lightImage: Assets.images.onboardingLight3,
      darkImage: Assets.images.onboardingDark3,
      title: 'Connect with Friends & Share Moments',
      description: 'Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.',
    ),
  ];
}
