import 'package:evently/core/color/App_colors.dart';
import 'package:evently/core/util/Section.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SectionItem extends StatelessWidget {
  bool isSlected;
  final Section section;
   SectionItem({super.key,required this.isSlected,required this.section});

  @override
  Widget build(BuildContext context) {
    var languageProvider =Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),

        // Background Color
        color: isSlected
            ? (isDark
            ? const Color(0xFF2865E8)
            : const Color(0xFF174AA8))
            : (isDark
            ? const Color(0xFF071936)
            : Colors.white),

        // Border
        border: Border.all(
          color: isSlected
              ? Colors.transparent
              : (isDark
              ? const Color(0xFF173B80)
              : Colors.transparent),
          width: 1.2,
        ),
      ),

      child: Row(
        children: [
          Icon(
            section.icon,
            color: isSlected
                ? Colors.white
                : (isDark
                ? const Color(0xFF568BFF)
                : const Color(0xFF174AA8)),
          ),

          const SizedBox(width: 6),

          Text(
            section.getname(languageProvider.appLanguage),
            style: TextStyle(
              color: isSlected
                  ? Colors.white
                  : (isDark
                  ? Colors.white
                  : Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
