import 'package:evently/core/App_screen/Add_screen.dart';
import 'package:evently/core/App_screen/All_screens.dart';
import 'package:evently/core/App_screen/Forget%20_Screen.dart';
import 'package:evently/core/App_screen/Login_Screen.dart';
import 'package:evently/core/App_screen/Onboarding%20_screen.dart';
import 'package:evently/core/App_screen/Register_Screen.dart';
import 'package:evently/core/App_screen/Start_Screen.dart';
import 'package:evently/core/App_screen/Taps_Screen.dart';
import 'package:evently/core/App_screen/splash_screen.dart';
import 'package:evently/core/color/App_them.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:evently/providers/Home_Provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // حمّل الثيم واللغة المحفوظين
  final themeProvider = AppThemePro();
  final languageProvider = AppLanguagePro();
  await themeProvider.loadTheme();
  await languageProvider.loadLanguage();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: languageProvider),
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var ThemeProvider = Provider.of<AppThemePro>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,



      locale: Locale(languageProvider.appLanguage),
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,

      initialRoute: AllScreens.Splash,
       routes: {
        AllScreens.Splash:(context) => SplashScreen(),
        AllScreens.Start:(context) => StartScreen(),
        AllScreens.Onboarding:(context) => OnboardingScreen(),
        AllScreens.Login:(context) => LoginScreen(),
        AllScreens.Register:(context) => RegisterScreen(),
        AllScreens.Forget:(context) => ForgetScreen(),
        AllScreens.Taps:(context) =>TapsScreen(),
        AllScreens.Add:(context) =>AddScreen(),
       },
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode:ThemeProvider.appTheme ,
    );
  }
}
