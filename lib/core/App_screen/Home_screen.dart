import 'dart:async';

import 'package:evently/core/color/App_colors.dart';
import 'package:evently/core/util/Box_screen.dart';
import 'package:evently/core/util/Event.dart';
import 'package:evently/core/util/Tap_Section.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/photos/App_size.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:evently/providers/Home_Provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/user_provider.dart';
import '../util/Dialog_util.dart';
import '../util/firebase_utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Event> events = [];
  StreamController controller = StreamController<int>();

  @override
  /* void initState() {
    super.initState();
    getEvents();
  */
  final Stream<List<Event>> eventsStream = FirebaseUtils.getEventsStream();
  @override
  Widget build(BuildContext context) {
    controller.add(1);
    controller.add(2);
    controller.add(3);
    controller.add(4);
    var provider =Provider.of<HomeProvider>(context);
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    var userprovider = Provider.of<UserProvider>(context);
    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    return ChangeNotifierProvider(
      create: (context) =>HomeProvider() ,
      builder: (context, child) {
        return Column(
          spacing: 10,
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.welcome_back,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: isDark ? AppColors.Darkhint : AppColors.hint,
                      ),
                    ),

                    Text(
                      userprovider.CurrentUser?.name ?? '',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: isDark ? AppColors.light : AppColors.Black,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Icon(
                  isDark ? Icons.dark_mode_outlined : Icons.wb_sunny_outlined,
                  size: 35,
                  color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                ),
                SizedBox(width: 12),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.en,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            TapSection(),

            Expanded(
              child: Expanded(

                child: StreamBuilder<List<Event>>(

                  stream: eventsStream,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          snapshot.error.toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 16),
                        ),
                      );
                    }

                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    var selected = Provider.of<HomeProvider>(context).selectedName;
                    var events = snapshot.data!
                        .where((e) => selected == null || e.eventName == selected)
                        .toList();
                    return ListView.separated(
                      itemCount: events.length,
                      itemBuilder: (context, index) {
                        return BoxScreen(event: events[index]);
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: AppSize.height(context) * 0.02);
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        );

      }
);
}
}


    /*  child: Column(
        spacing: 10,
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.welcome_back,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isDark ? AppColors.Darkhint : AppColors.hint,
                    ),
                  ),

                  Text(
                    userprovider.CurrentUser!.name,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppColors.light : AppColors.Black,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Icon(
                isDark ? Icons.dark_mode_outlined : Icons.wb_sunny_outlined,
                size: 35,
                color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
              ),
              SizedBox(width: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  AppLocalizations.of(context)!.en,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          TapSection(),

          Expanded(
            child: Expanded(
              child: StreamBuilder<List<Event>>(
                stream: eventsStream,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        snapshot.error.toString(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    );
                  }

                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  var events = snapshot.data!;
                  return ListView.separated(
                    itemCount: events.length,
                    itemBuilder: (context, index) {
                      return BoxScreen(event: events[index]);
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: AppSize.height(context) * 0.02);
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
  /* Future<void> getEvents() async {
    try {
      var data = await FirebaseUtils.getEventCollection().get();
      if (!mounted) return;
      setState(() {
        events = data.docs.map((e) => e.data()).toList();
      });
    } catch (e) {
      if (!mounted) return;
      DialogUtil.showMessage(context: context, message: e.toString());
 */ */

