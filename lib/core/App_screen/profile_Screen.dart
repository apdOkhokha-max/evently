import 'package:evently/core/App_screen/All_screens.dart';
import 'package:evently/core/App_screen/Item_Screen.dart';
import 'package:evently/core/color/App_colors.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/photos/App_photos.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    var userprovider = Provider.of<UserProvider>(context);

    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    return Scaffold(
      body: 
       SafeArea(
         child: Column(
           children: [
             Center(child:
             Padding(
               padding: const EdgeInsets.symmetric(
                 vertical: 30
               ),
               child: ClipOval(
                 child: Image.asset(
                   AppPhotos.Profil,
                   width: 104,
                   height: 104,
                   fit: BoxFit.cover,
                 ),
               ),
             )),
             Text(userprovider.CurrentUser?.name ?? '',
               style: TextStyle(
                 color: isDark?AppColors.InLine:AppColors.Black,
                 fontWeight: FontWeight.w600,
                 fontSize: 20
               )
             ),
             Text(userprovider.CurrentUser?.email ?? '',
                 style: TextStyle(
                     color: isDark?AppColors.InLine:AppColors.Black,
                     fontWeight: FontWeight.w400,
                     fontSize: 14
                 )
             ),
       SizedBox(height: 30,),
       Padding(
    padding: const EdgeInsets.symmetric(horizontal: 0,),
    child: Column(
    children: [

    ProfileItem(
    title: AppLocalizations.of(context)!.dark_mode,
    trailing: Switch(
      inactiveTrackColor: AppColors.InLine,
      activeTrackColor: AppColors.DarkBlue,
      value: isDark,
    onChanged: (value) {
    themeProvider.changeTheme(
    value ? ThemeMode.dark : ThemeMode.light,
      );
     },
    ),
    ),

    ProfileItem(
    title: AppLocalizations.of(context)!.language,
    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
    onTap: () => _showLanguageSheet(context),
    ),
    ProfileItem(
    title: AppLocalizations.of(context)!.logout,
    trailing: const Icon(Icons.logout, color: Colors.red),
      onTap: () async {
        await FirebaseAuth.instance.signOut();
        if (!context.mounted) return;
        Navigator.of(context).pushNamedAndRemoveUntil(
          AllScreens.Login,
              (route) => false,
        );
      },
            ),
               ],
               ),
             )
           ]
         )
       )
    );
  }
  void _showLanguageSheet(BuildContext context) {
    final languageProvider =
    Provider.of<AppLanguagePro>(context, listen: false);

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('English'),
                trailing: languageProvider.appLanguage == 'en'
                    ? const Icon(Icons.check)
                    : null,
                onTap: () {
                  languageProvider.changeLanguage('en');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('العربية'),
                trailing: languageProvider.appLanguage == 'ar'
                    ? const Icon(Icons.check)
                    : null,
                onTap: () {
                  languageProvider.changeLanguage('ar');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
