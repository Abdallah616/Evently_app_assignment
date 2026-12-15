import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/services/shared_preferences_service.dart';
import 'package:evently_app_c21/main.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      final String nextRoute;
      if (!SharedPreferencesService.isOnboardingCompleted) {
        nextRoute = AppRoutingNames.onBoarding;
      } else if (FirebaseAuth.instance.currentUser != null) {
        nextRoute = AppRoutingNames.layout;
      } else {
        nextRoute = AppRoutingNames.login;
      }

      navigatorKey.currentState!.pushNamedAndRemoveUntil(
        nextRoute,
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 35),
        child: Assets.images.eventlyLogo.image(),
      ),
    );
  }
}
