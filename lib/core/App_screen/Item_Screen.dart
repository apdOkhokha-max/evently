import 'package:evently/core/color/App_colors.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileItem extends StatelessWidget {
  final String title;
  final Widget trailing;
  final VoidCallback? onTap;

  const ProfileItem({
    super.key,
    required this.title,
    required this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<AppThemePro>(context).appTheme == ThemeMode.dark;
    return Padding(

      padding: const EdgeInsets.only(bottom: 15),
      child: Material(

        color: isDark ? AppColors.InDarkLine : AppColors.InLine,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
          ),
        ),

        child: InkWell(
          customBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark ? AppColors.light : AppColors.Black,
                  ),
                ),
                trailing,

              ],
            ),
          ),
        ),
      ),
    );
  }
}