import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/modules/sign_in/sign_in_view.dart';
import 'package:evently_app_c21/modules/sign_up/sign_up_view.dart';
import 'package:evently_app_c21/modules/splash/splash_view.dart';
import 'package:flutter/material.dart';

abstract class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutingNames.initial:
        return MaterialPageRoute(
          builder: (context) => const SplashView(),
          settings: settings,
        );

      case AppRoutingNames.login:
        return MaterialPageRoute(
          builder: (context) => const SignInView(),
          settings: settings,
        );

      case AppRoutingNames.register:
        return MaterialPageRoute(
          builder: (context) => const SignUpView(),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (context) => const SplashView(),
          settings: settings,
        );
    }
  }
}
