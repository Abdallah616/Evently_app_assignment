import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:evently_app_c21/modules/add_event/add_event_view.dart';
import 'package:evently_app_c21/modules/event_details/edit_event_view.dart';
import 'package:evently_app_c21/modules/event_details/event_details_view.dart';
import 'package:evently_app_c21/modules/forget_password/forget_password_view.dart';
import 'package:evently_app_c21/modules/layout/pages/layout_view.dart';
import 'package:evently_app_c21/modules/on_boarding/on_boarding_intro_view.dart';
import 'package:evently_app_c21/modules/on_boarding/on_bording_view.dart';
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

      case AppRoutingNames.onBoarding:
        return MaterialPageRoute(
          builder: (context) => const OnBoardingView(),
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

      case AppRoutingNames.forgotPassword:
        return MaterialPageRoute(
          builder: (context) => ForgetPasswordView(),
          settings: settings,
        );

      case AppRoutingNames.layout:
        return MaterialPageRoute(
          builder: (context) => const LayoutView(),
          settings: settings,
        );

      case AppRoutingNames.addEvents:
        return MaterialPageRoute(
          builder: (context) => const AddEventView(),
          settings: settings,
        );

      case AppRoutingNames.onBoardingIntro:
        return MaterialPageRoute(
          builder: (context) => const OnBoardingIntroView(),
          settings: settings,
        );

      case AppRoutingNames.eventDetails:
        final eventData = settings.arguments as EventDataModel;
        return MaterialPageRoute(
          builder: (context) => EventDetailsView(eventDataModel: eventData),
          settings: settings,
        );

      case AppRoutingNames.editEvent:
        final eventData = settings.arguments as EventDataModel;
        return MaterialPageRoute(
          builder: (context) => EditEventView(eventDataModel: eventData),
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
