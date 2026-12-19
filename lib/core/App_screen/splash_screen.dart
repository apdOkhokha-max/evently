

import 'package:evently/core/App_screen/All_screens.dart';
import 'package:evently/core/App_screen/Onboarding%20_screen.dart';
import 'package:evently/core/color/App_colors.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/photos/App_photos.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../providers/user_provider.dart';
import '../util/firebase_utils.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 3));

    final prefs = await SharedPreferences.getInstance();
    final seenOnboarding = prefs.getBool('seenOnboarding') ?? false;
    final loggedIn = FirebaseAuth.instance.currentUser != null;

    if (!mounted) return;

    if (!seenOnboarding) {
      Navigator.pushReplacementNamed(context, AllScreens.Start);
    } else if (!loggedIn) {
      Navigator.pushReplacementNamed(context, AllScreens.Login);
    } else {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final myUser = await FirebaseUtils.getUesrFromFireStor(uid);
      if (!mounted) return;
      if (myUser != null) {
        Provider.of<UserProvider>(context, listen: false).updateUser(myUser);
      }
      Navigator.pushReplacementNamed(context, AllScreens.Taps);
    }
  }

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);


    final bool isDark = themeProvider.appTheme == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.dark : AppColors.light,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Spacer(),


            Image.asset(
              isDark ? AppPhotos.DarkEvently : AppPhotos.Evently,
              width: 260,
            ),

            Spacer(),


            Image.asset(
              isDark ? AppPhotos.darkEventlySplash : AppPhotos.EventlySplash,
              height: 24,
            ),
            SizedBox(height: 6),

            Center(
              child: Text(
                'Supervised by Mohamed Nabil',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),

            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
