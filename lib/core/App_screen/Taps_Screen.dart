import 'package:evently/core/App_screen/All_screens.dart';
import 'package:evently/core/App_screen/Favourite_Screen.dart';
import 'package:evently/core/App_screen/Home_screen.dart';
import 'package:evently/core/App_screen/profile_Screen.dart';
import 'package:evently/core/color/App_colors.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/photos/App_size.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TapsScreen extends StatefulWidget {
  const TapsScreen({super.key});
  @override
  State<TapsScreen> createState() => _TapsScreenState();
}

class _TapsScreenState extends State<TapsScreen> {
  int selectedIndex = 0;

  final List<Widget> tabs =  [
    HomeScreen(),
    FavouriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    var width = AppSize.width(context);
    var height = AppSize.height(context);
    return Scaffold(
      body: SafeArea
        (child: Padding(
          padding:  EdgeInsets.symmetric(
            horizontal:16,
            vertical: 16
          ),
          child: tabs[selectedIndex],
        )),
      floatingActionButton: FloatingActionButton(
        shape:  CircleBorder(),
        backgroundColor:
        isDark?AppColors.LightBlue:AppColors.DarkBlue,
        onPressed: () {
          Navigator.pushNamed(context, AllScreens.Add);
        },
        child:  Icon(Icons.add,color: AppColors.light,),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: isDark?AppColors.dark:AppColors.InLine,
        currentIndex: selectedIndex,
        onTap: (i) => setState(() => selectedIndex = i),
        selectedItemColor: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
        unselectedItemColor: isDark ? AppColors.light : Colors.grey,
        items:  [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined,
              ),
              activeIcon: Icon(Icons.home,
              color: isDark?AppColors.LightBlue:AppColors.DarkBlue,),
              label: AppLocalizations.of(context)!.home),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite,
              color: isDark?AppColors.LightBlue:AppColors.DarkBlue,),
              label: AppLocalizations.of(context)!.favourite),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person,
              color:
              isDark?AppColors.LightBlue:AppColors.DarkBlue,),
              label: AppLocalizations.of(context)!.profile,
          ),
        ],
      ),
    );
  }
}