import 'package:evently/core/App_screen/All_screens.dart';
import 'package:evently/core/color/App_bottom.dart';
import 'package:evently/core/color/App_colors.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/photos/App_photos.dart';
import 'package:evently/photos/App_size.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);


    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    FloatingActionButton:
    return Scaffold(body:
        SafeArea(
          child:
          Padding(
            padding:  EdgeInsets.symmetric(vertical: 25,
            horizontal: 20),
            child: Column(
                children: [
                  Image.asset(isDark ? AppPhotos.DarkSmallStart :AppPhotos.SmallStart),
                  SizedBox(height:AppSize.height(context)*0.05,),
                  Center(child: Image.asset(isDark ? AppPhotos.DarkBigStart :AppPhotos.BigStart)),
            Align(
                    alignment: AlignmentDirectional.centerStart,
                      child:
                          Text(
                        AppLocalizations.of(context)!.personalize_your_experience,
                        style:  TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color:  isDark?AppColors.light:AppColors.dark
                        ),
                      ),


            ),
                  SizedBox(height: 16,),
                  Text(AppLocalizations.of(context)!.choose_theme_and_language
                  ,style:  TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: isDark?AppColors.light:AppColors.dark
                    ),),
                  SizedBox(height: 30,),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(AppLocalizations.of(context)!.language,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 20,
                          color: isDark?AppColors.light:AppColors.dark
                        ),

                      ),
                      Spacer(),
                      LangButton(
                        child: Text( 'English',style: TextStyle(color:
                        isDark?AppColors.light:AppColors.dark)
                            ),
                        selected: languageProvider.appLanguage == 'en',
                        onTap: () => languageProvider.changeLanguage('en'),
                      ),
                       SizedBox(width: 8),
                      LangButton(
                        child: Text( 'Arabic',
                          style: TextStyle(color:
                          isDark?AppColors.light:AppColors.dark)),
                        selected: languageProvider.appLanguage == 'ar',
                        onTap: () => languageProvider.changeLanguage('ar'),
                      ),
                    ],
                  ),
                  SizedBox(height:AppSize.height(context)*0.02 ,),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(AppLocalizations.of(context)!.theme,
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                            color: isDark?AppColors.light:AppColors.dark
                        ),

                      ),
                      Spacer(),
                      LangButton(
                        child:  Icon(Icons.light_mode_outlined
                          ,color: isDark?AppColors.light:AppColors.dark ,),
                        selected: themeProvider.appTheme == ThemeMode.light,
                        onTap: () => themeProvider.changeTheme(ThemeMode.light),
                      ),
                       SizedBox(width: 8),
                      LangButton(
                        child:  Icon(Icons.dark_mode,
                            color: isDark?AppColors.light:AppColors.dark),
                        selected: themeProvider.appTheme == ThemeMode.dark,
                        onTap: () => themeProvider.changeTheme(ThemeMode.dark),
                      ),
                    ],
                  ),
                  Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(style:
                      ElevatedButton.styleFrom(
                        backgroundColor:  isDark?AppColors.LightBlue:AppColors.DarkBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(16)
                        )
                      )
                    ,onPressed:(){
                      Navigator.popAndPushNamed(context, AllScreens.Onboarding);
                    },
                      child:
                      Text(AppLocalizations.of(context)!.lets_start,
                      style: TextStyle(
                        color: AppColors.light,
                        fontSize: 20,
                        fontWeight: FontWeight.w500
                      ),)
                      ,)

                  ),
                  SizedBox(height: 25,)


                ],

              ),
          ),
          ),


    );
  }
}
