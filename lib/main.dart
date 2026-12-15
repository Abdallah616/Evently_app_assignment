import 'package:bot_toast/bot_toast.dart';
import 'package:evently_app_c21/core/config/routing/app_router.dart';
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_theme_manager.dart';
import 'package:evently_app_c21/core/services/loading_services.dart';
import 'package:evently_app_c21/firebase_options.dart';
import 'package:evently_app_c21/l10n/app_localizations.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import 'core/services/shared_preferences_service.dart';

/// observer design pattern
///

/// third party [Firebase]
/// Flutter [SDK]
///
/// 1- Cloud Firestore Database

final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  ///
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesService.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize();

  runApp(
    ChangeNotifierProvider(
      create: (context) => SettingsProvider(),
      child: MyApp(),
    ),
  );

  configLoading();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SettingsProvider>(context);
    return MaterialApp(
      themeMode: provider.currentTheme,
      debugShowCheckedModeBanner: false,
      theme: AppThemeManager.lightTheme,
      darkTheme: AppThemeManager.darkTheme,
      initialRoute: AppRoutingNames.initial,
      onGenerateRoute: AppRouter.onGenerateRoute,
      navigatorKey: navigatorKey,
      locale: Locale(provider.currentLanguage),
      localizationsDelegates: [
        AppLocalizations.delegate, // Add this line
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: EasyLoading.init(builder: BotToastInit()),
    );
  }
}
