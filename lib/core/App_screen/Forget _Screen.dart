import 'package:evently/core/App_screen/All_screens.dart';
import 'package:evently/core/color/App_colors.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/photos/App_photos.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ForgetScreen extends StatelessWidget {
  const ForgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    return Scaffold(
      body:
        SafeArea(
          child: Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 25
                    ),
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
                        onTap: () => Navigator.of(context).pop(),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            size: 18,
                            color: isDark ? AppColors.light : AppColors.DarkBlue,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 65),
                  Text(
                    AppLocalizations.of(context)!.forget_password,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.light : AppColors.DarkBlue,
                    ),
                  ),
                ]
              ),
              Image.asset(
                  isDark?AppPhotos.ForgetDark:AppPhotos.Forget
              ),
              SizedBox(height: 40,),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      AppLocalizations.of(context)!.reset_password,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: AppColors.InLine,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          
        ),
      
    );
  }
}
