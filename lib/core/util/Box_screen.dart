import 'package:evently/core/color/App_colors.dart';
import 'package:evently/core/util/Event.dart';
import 'package:evently/core/util/firebase_utils.dart';
import 'package:evently/photos/App_photos.dart';
import 'package:evently/photos/App_size.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'Details_Screen.dart';

class BoxScreen extends StatefulWidget {
  Event event;

   BoxScreen({super.key,required this.event});

  @override
  State<BoxScreen> createState() => _BoxScreenState();
}

class _BoxScreenState extends State<BoxScreen> {
  late UserProvider userprovider;

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    userprovider = Provider.of<UserProvider>(context);
    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    return InkWell(
      onTap: () =>
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => DetailsScreen(event: widget.event)),
          ),
      child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
              width: 2,
            ),
            image: DecorationImage(image:
            AssetImage(
                widget.event.image
              // isDark?AppPhotos.birthday:AppPhotos.darkbirthday,
            ),
              fit: BoxFit.fill,
            ),


          ),
          height: AppSize.height(context) * 0.25,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 5
                ),
                padding:
                EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 6),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(width: 2,
                      color: isDark ? AppColors.OutDarkLine : AppColors
                          .OutLine,),
                    color: isDark ? AppColors.dark : AppColors.light

                ),
                height: 40,
                width: 66,
                child: FittedBox(
                  child: Text(
                    DateFormat('dd/MMM').format(widget.event.eventDate),
                    style: TextStyle(
                      color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),


              ),
              Spacer(),
              Container(margin: EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 5
              ),
                padding:
                EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 0),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(width: 2,
                      color: isDark ? AppColors.OutDarkLine : AppColors
                          .OutLine,),
                    color: isDark ? AppColors.dark : AppColors.light

                ),
                height: 45,
                width: double.infinity,
                child: Row(
                    children: [
                      Text(widget.event.title,
                        style: TextStyle(
                            color: isDark ? AppColors.LightBlue : AppColors
                                .DarkBlue,
                            fontSize: 14,
                            fontWeight: FontWeight.w500
                        ),),
                      Spacer(),
                      IconButton(onPressed: () {
                        togglefav(widget.event);
                      },
                        icon: Icon(
                          widget.event.userfav.contains(
                            Provider
                                .of<UserProvider>(context)
                                .CurrentUser
                                ?.id ?? '',
                          )
                              ? Icons.favorite
                              : Icons.favorite_border_outlined,
                          size: 30,
                          color: isDark ? AppColors.LightBlue : AppColors
                              .DarkBlue,
                        ),
                      )

                    ]

                ),

              ),
            ],
          )

      ),
    );
  }

  void togglefav(Event event) async {
    var collection = FirebaseUtils.getEventCollection();
    final usingid =
        Provider.of<UserProvider>(context, listen: false).CurrentUser?.id;
    if (usingid == null) return;

    if (event.userfav.contains(usingid)) {
      event.userfav.remove(usingid);
    } else {
      event.userfav.add(usingid);
    }
    setState(() {});
    await collection.doc(event.eventId).update({'userfav': event.userfav});
  }
}