import 'package:evently/core/color/App_colors.dart';
import 'package:evently/core/util/Box_screen.dart';
import 'package:evently/core/util/Custom_text.dart';
import 'package:evently/core/util/Event.dart';
import 'package:evently/core/util/Section.dart';
import 'package:evently/core/util/Section_Item.dart';
import 'package:evently/core/util/Tap_Section.dart';
import 'package:evently/core/util/copy_tap.dart';
import 'package:evently/core/util/firebase_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/photos/App_photos.dart';
import 'package:evently/photos/App_size.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart' as locale;
import '../util/Dialog_util.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  DateTime? selectedDate ;
  TimeOfDay? selectedTime ;
  final List<Section> sections = Section.getSection();   // من غير All
  int selectedIndex = 0;
  final titleController = TextEditingController();
  final descController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var languageProvider =  Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    var width = AppSize.width(context);
    var height = AppSize.height(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark?AppColors.dark:AppColors.light,
        centerTitle: true,
        title: Text(AppLocalizations.of(context)!.add_event,
        style: TextStyle(
          color: isDark?AppColors.light:AppColors.Black,
            fontWeight: FontWeight.w500,
          fontSize: 20
        ),),
        leading:
           Padding(
             padding: const EdgeInsets.symmetric(
               vertical: 8,
               horizontal: 8
             ),
             child: Material(
              color: isDark ? AppColors.InDarkLine : AppColors.InLine,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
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
        ),
      body:SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(
            horizontal: 16,
            vertical: 10
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 15,
            children: [
              Container(height:200 ,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark?AppColors.OutDarkLine:AppColors.OutLine,

                    width: 2 ,
                  ),
                  image: DecorationImage(
                    image: AssetImage(sections[selectedIndex].getimage(isDark)),
                    fit: BoxFit.fill,
                  ),


                ),
              ),
              //const SizedBox(height: 16),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: sections.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) => GestureDetector(
                    onTap: () => setState(() => selectedIndex = i),
                    child: SectionItem(
                      section: sections[i],
                      isSlected: i == selectedIndex,
                    ),
                  ),
                ),
              ),
             // const SizedBox(height: 16),

             // CopyTap(),
              Text(AppLocalizations.of(context)!.title,
              style: TextStyle(
                color: isDark?AppColors.light:AppColors.Black,
                fontSize: 16,
                fontWeight: FontWeight.w500
              ),),
              CustomText(
                controller: titleController,
                borderColor:isDark?AppColors.OutDarkLine:AppColors.OutLine,
                fillColor: isDark ? AppColors.InDarkLine : Colors.white,
                filled: true,
                hintText:AppLocalizations.of(context)!.event_title ,
                hintstyle: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: isDark ? AppColors.Darkhint : AppColors.hint,
                ),
                style: TextStyle(
                    color: isDark?AppColors.light:AppColors.Black
                ),

              ),
              Text(AppLocalizations.of(context)!.description,
                  style: TextStyle(
                      color: isDark?AppColors.light:AppColors.Black,
                      fontSize: 16,
                      fontWeight: FontWeight.w500
                  )),
              CustomText(
                controller: descController,
                maxLines: 5,
                textAlignVertical: TextAlignVertical.top,
                borderColor:isDark?AppColors.OutDarkLine:AppColors.OutLine,
                fillColor: isDark ? AppColors.InDarkLine : Colors.white,
                filled: true,
                hintText:AppLocalizations.of(context)!.event_description ,
                hintstyle: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: isDark ? AppColors.Darkhint : AppColors.hint,
                ),
                style: TextStyle(
                    color: isDark?AppColors.light:AppColors.Black
                ),

              ),
              Row(
                children: [
                  Icon(Icons.date_range_outlined,
                  color: isDark?AppColors.LightBlue:AppColors.DarkBlue,
                  ),
                  
                  SizedBox(width: 10,),
                  Text(AppLocalizations.of(context)!.event_date,
                  style: TextStyle(
                      fontWeight:FontWeight.w500,
                  fontSize: 16,
                    color: isDark?AppColors.light:AppColors.Black
                  ),),
                  Spacer(),
                  TextButton(
                    style: TextButton.styleFrom(
                      minimumSize: Size.zero,
                      padding: EdgeInsets.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: selectedDate ?? DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                      );
                      if (date != null) {
                        setState(() => selectedDate = date);
                      }
                    },
                    child: Text(
                      selectedDate == null
                          ? AppLocalizations.of(context)!.choose_date
                          : DateFormat('d MMM yyyy').format(selectedDate!),
                      style: TextStyle(
                        color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        decoration: TextDecoration.underline,
                        decorationColor: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                      ),
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    AppLocalizations.of(context)!.event_time,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: isDark ? AppColors.light : AppColors.Black,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    style: TextButton.styleFrom(
                      minimumSize: Size.zero,
                      padding: EdgeInsets.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () async {
                      final time = await showTimePicker(
                        context: context,
                        initialTime: selectedTime ?? TimeOfDay.now(),
                      );
                      if (time != null) {
                        setState(() => selectedTime = time);
                      }
                    },
                    child: Text(
                      selectedTime == null
                          ? AppLocalizations.of(context)!.choose_time
                          : selectedTime!.format(context),
                      style: TextStyle(
                        color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        decoration: TextDecoration.underline,
                        decorationColor: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    addevent();
                  },
                  child: Text(
                    AppLocalizations.of(context)!. add_event,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: AppColors.InLine,
                    ),
                  ),
                ),
              ),




            ],
          ),
        )
      )



    );
  }

  void addevent() async {
    final isDark = Provider.of<AppThemePro>(context, listen: false).appTheme ==
        ThemeMode.dark;
    final section = sections[selectedIndex];

    Event event = Event(
      id: section.id,
      title: titleController.text,
      desc: descController.text,
      eventName: section.nameEn,
      image: isDark ? section.imageDark : section.imagelight,
      eventDate: selectedDate!,
      eventTime: selectedTime!.format(context),
    );

    DialogUtil.showloading(context: context, loading: 'Adding event...');
    try {
      var collection = FirebaseUtils.getEventCollection();
      var doc=collection.doc();
      event.eventId=doc.id;
      await doc.set(event);
    //  await collection.doc().set(event);
      if (!mounted) return;
      DialogUtil.hideloding(context: context);
      DialogUtil.showMessage(
        context: context,
        message: 'Event Added',
        posActionName: 'OK',
        onPosActoin: () => Navigator.pop(context),
      );
    } catch (e) {
      if (!mounted) return;
      DialogUtil.hideloding(context: context);
      DialogUtil.showMessage(
        context: context,
        message: e.toString(),
        posActionName: 'OK',
      );
    }
  }

  void chooseDate()async{
   var choosedate = await showDatePicker(context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(Duration(days: 365)));
   if(choosedate!=null){
     selectedDate = choosedate;

   }

  }

  void chooseTime()async{
    var choosetime =await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now());
    if(choosetime!=null){
      selectedTime=choosetime;
    }

  }
}
