import 'package:evently/core/color/App_colors.dart';
import 'package:evently/core/util/Box_screen.dart';
import 'package:evently/core/util/Custom_text.dart';
import 'package:evently/core/util/Event.dart';
import 'package:evently/core/util/firebase_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/photos/App_size.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavouriteScreen extends StatelessWidget {
   FavouriteScreen({super.key});
late UserProvider userprovider;
  @override
  Widget build(BuildContext context) {
     userprovider = Provider.of<UserProvider>(context);
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    return Scaffold(
      body: Column(
        spacing: AppSize.height(context) * 0.02,
        children: [
          CustomText(
            borderColor: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
            fillColor: isDark ? AppColors.InDarkLine : Colors.white,
            filled: true,
            hintText: AppLocalizations.of(context)!.search_for_event,
            hintstyle: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: isDark ? AppColors.Darkhint : AppColors.hint,
            ),
            suffixIcon: Icon(
              Icons.search_outlined,
              size: 24,
              color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
            ),
            style: TextStyle(color: isDark ? AppColors.light : AppColors.Black),
          ),
          Expanded(
            child: StreamBuilder<List<Event>>(
              stream: getFavEvents(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                } else {
                  var events = snapshot.data ?? [];
                  if (events.isEmpty) {
                    return const Center(
                      child: Text("No Fav Found", style: TextStyle(color: Colors.grey)),
                    );
                  }
                  return ListView.separated(
                    itemBuilder: (context, index) {
                      return BoxScreen(
                        key: ValueKey(events[index].eventId),
                        event: events[index],
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: AppSize.height(context) * 0.02);
                    },
                    itemCount: events.length,
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
   Stream<List<Event>> getFavEvents()  {
     String userId = userprovider.CurrentUser?.id ?? '';
     var collection = FirebaseUtils.getEventCollection();
     var stream = collection.where('userfav', arrayContains: userId).snapshots();

     return stream.map((event) {
       return event.docs.map((e) {
         return e.data();
       },).toList();
     },);
   }
}
