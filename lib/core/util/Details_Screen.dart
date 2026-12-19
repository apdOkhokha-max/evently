import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../providers/App_ Theme.dart';
import '../../providers/App_Language.dart';
import '../color/App_colors.dart';
import 'Edit_Screen.dart';
import 'Event.dart';
import 'firebase_utils.dart';

class DetailsScreen extends StatelessWidget {
  final Event event;
  const DetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    final bool isDark = themeProvider.appTheme == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.dark : AppColors.light,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.dark : AppColors.light,
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.InDarkLine : AppColors.InLine,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                ),
              ),
              child: Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
              ),
            ),
          ),
        ),
        title: Text(
          'Event details',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 16,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => EditScreen(event: event)),
            ),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isDark ? AppColors.InDarkLine : AppColors.InLine,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                ),
              ),
              child: Icon(
                Icons.edit_outlined,
                size: 18,
                color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () async {
              await FirebaseUtils.deleteEvent(event);
              Navigator.pop(context);
            },
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isDark ? AppColors.InDarkLine : AppColors.InLine,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red),
              ),
              child: const Icon(
                Icons.delete_outline,
                size: 18,
                color: Colors.red,
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة الكاتيجوري
            Container(
              height: MediaQuery.of(context).size.height * 0.25,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                  width: 2,
                ),
                image: DecorationImage(
                  image: AssetImage(event.image),
                  fit: BoxFit.fill,
                ),
              ),
            ),
            const SizedBox(height: 16),


            Text(
              event.title,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? AppColors.InDarkLine : AppColors.InLine,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.dark : AppColors.light,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                      ),
                    ),
                    child: Icon(
                      Icons.calendar_month,
                      color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('dd MMMM').format(event.eventDate),
                        style: TextStyle(
                          color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        event.eventTime,
                        style: TextStyle(
                          color: isDark ? AppColors.InIcon : AppColors.hint,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),


            Text(
              'Description',
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? AppColors.InDarkLine : AppColors.InLine,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                ),
              ),
              child: Text(
                event.desc,
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}