import 'package:evently/core/App_screen/All_screens.dart';
import 'package:evently/core/color/App_bottom.dart';
import 'package:evently/core/color/App_colors.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/photos/App_photos.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}
class _OnboardingScreenState extends State<OnboardingScreen> {
  final introKey = GlobalKey<IntroductionScreenState>();
  int currentPage = 0;
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    return Scaffold(
      body: Stack(
          children: [
          IntroductionScreen(
          key: introKey,
          globalBackgroundColor: isDark ? AppColors.dark : AppColors.light,
        onChange: (i) => setState(() => currentPage = i),
            globalHeader: SafeArea(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    isDark ? AppPhotos.DarkSmallStart : AppPhotos.SmallStart,
                    height: 40,
                  ),
                  if (currentPage > 0)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Material(
                          color: isDark ? AppColors.InDarkLine : AppColors.InLine,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(
                              color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                              width: 1,
                            ),
                          ),
                          child: InkWell(
                            customBorder: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            onTap: () => introKey.currentState?.previous(),
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child:  Icon(
                              Icons.arrow_back_ios_new,
                              size: 18,
                              color: isDark ? AppColors.light : AppColors.DarkBlue,
                            ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Material(
                        color: isDark ? AppColors.InDarkLine : AppColors.InLine,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                            width: 1,
                          ),
                        ),
                        child: InkWell(
                          customBorder: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          onTap: () async {
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setBool('seenOnboarding', true);
                            if (!context.mounted) return;
                            Navigator.of(context).pushReplacementNamed(AllScreens.Login);
                          },
                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            child: Text(
                              AppLocalizations.of(context)!.skip,
                              style: TextStyle(
                                color: isDark ? AppColors.light : AppColors.DarkBlue,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          pages: [
            PageViewModel(
              titleWidget: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  AppLocalizations.of(context)!.find_events_that_inspire_you,
                  style: TextStyle(
                    color: isDark ? AppColors.light : AppColors.Black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              bodyWidget: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  AppLocalizations.of(context)!.find_events_body,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: isDark ? AppColors.light :AppColors.Black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    height: 1.5
                  ),
                ),
              ),
              image: Image.asset(
                isDark ? AppPhotos.On1 : AppPhotos.OnDark1,
              ),
              decoration: const PageDecoration(
                imageFlex: 5,
                bodyFlex: 2,
                imageAlignment: Alignment.center,
                titlePadding: EdgeInsets.only(bottom: 8),
                contentMargin: EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
            PageViewModel(
              titleWidget: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  AppLocalizations.of(context)!.effortless_event_planning,
                  style: TextStyle(
                    color: isDark ? AppColors.light : AppColors.Black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              bodyWidget: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  AppLocalizations.of(context)!.plan_your_events_body,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      color: isDark ? AppColors.light :AppColors.Black,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 1.5
                  ),
                ),
              ),
              image: Image.asset(
                isDark ? AppPhotos.On2 : AppPhotos.DarkOn2,
              ),
              decoration: const PageDecoration(
                imageFlex: 5,
                bodyFlex: 2,
                imageAlignment: Alignment.center,
                titlePadding: EdgeInsets.only(bottom: 8),
                contentMargin: EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
            PageViewModel(
              titleWidget: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  AppLocalizations.of(context)!.connect_with_friends_share_moments,
                  style: TextStyle(
                    color: isDark ? AppColors.light : AppColors.Black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              bodyWidget: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  AppLocalizations.of(context)!.share_the_memories_body,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      color: isDark ? AppColors.light :AppColors.Black,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 1.5
                  ),
                ),
              ),
              image: Image.asset(
                isDark ? AppPhotos.On3 : AppPhotos.DarkOn3,
              ),
              decoration: const PageDecoration(
                imageFlex: 5,
                bodyFlex: 2,
                imageAlignment: Alignment.center,
                titlePadding: EdgeInsets.only(bottom: 8),
                contentMargin: EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ],
            showSkipButton: false,
            showNextButton: false,
            showDoneButton: false,
            showBackButton: false,
         controlsPosition: Position(
            left: 0,
            right: 0,
            bottom: MediaQuery.of(context).size.height * 0.43,
          ),
          dotsDecorator:  DotsDecorator(
            size: Size(10, 10.0),
            color: Color(0xFFBDBDBD),
            activeSize: Size(21, 11),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(36)),
            ),
          ),
         ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 24,
              child: SizedBox(
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:  isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () async {
                    if (currentPage == 2) {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setBool('seenOnboarding', true);
                      if (!context.mounted) return;
                      Navigator.of(context).pushReplacementNamed(AllScreens.Login);
                    } else {
                      introKey.currentState?.next();
                    }
                  },
                  child: Text(
                    currentPage == 2
                        ? AppLocalizations.of(context)!.get_started
                        : AppLocalizations.of(context)!.next,
                    style: const TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
            ),

      ]
        ,)
    );
  }
}

