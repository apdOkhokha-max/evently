import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../providers/App_ Theme.dart';
import '../../providers/App_Language.dart';
import '../color/App_colors.dart';
import 'Event.dart';
import 'Section.dart';
import 'Section_Item.dart';
import 'firebase_utils.dart';

class EditScreen extends StatefulWidget {
  final Event event;
  const EditScreen({super.key, required this.event});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController titleCtrl;
  late TextEditingController descCtrl;
  late DateTime selectedDate;
  late String selectedTime;
  late String selectedCategory;


  List<Section> sections = Section.getSection();
  @override
  void initState() {
    super.initState();
    titleCtrl = TextEditingController(text: widget.event.title);
    descCtrl = TextEditingController(text: widget.event.desc);
    selectedDate = widget.event.eventDate;
    selectedTime = widget.event.eventTime;
    selectedCategory = widget.event.eventName;
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (d != null) setState(() => selectedDate = d);
  }

  Future<void> pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (t != null) setState(() => selectedTime = t.format(context));
  }


  Future<void> update() async {
    final isDark =
        Provider.of<AppThemePro>(context, listen: false).appTheme ==
            ThemeMode.dark;

    final selectedSection = sections[selectedIndex];

    final updated = Event(
      id: widget.event.id,
      eventId: widget.event.eventId,
      userfav: widget.event.userfav,
      title: titleCtrl.text,
      desc: descCtrl.text,
      eventName: selectedSection.nameEn,
      image: isDark
          ? selectedSection.imageDark
          : selectedSection.imagelight,
      eventTime: selectedTime,
      eventDate: selectedDate,
    );

    await FirebaseUtils.updateEvent(updated);

    if (!mounted) return;

    Navigator.pop(context);
    Navigator.pop(context);
  }

  int selectedIndex = 0;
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
          'Edit event',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 16,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              height: MediaQuery.of(context).size.height * 0.22,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                  width: 2,
                ),
               //image: DecorationImage(

                image: DecorationImage(
                  image: AssetImage(
                    isDark
                        ? sections[selectedIndex].imageDark
                        : sections[selectedIndex].imagelight,
                  ),
                  fit: BoxFit.fill,
                ),

                //  fit: BoxFit.fill,
                //),
              ),
            ),
            const SizedBox(height: 12),


            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: sections.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = i;
                      selectedCategory = sections[i].nameEn;
                    });
                  },
                  child: SectionItem(
                    section: sections[i],
                    isSlected: i == selectedIndex,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              'Title',
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: titleCtrl,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: InputDecoration(
                filled: true,
                fillColor: isDark ? AppColors.InDarkLine : AppColors.InLine,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),


            Text(
              'Description',
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: descCtrl,
              maxLines: 6,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: InputDecoration(
                filled: true,
                fillColor: isDark ? AppColors.InDarkLine : AppColors.InLine,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),


            Row(
              children: [
                Icon(
                  Icons.calendar_month,
                  size: 20,
                  color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                ),
                const SizedBox(width: 8),
                Text(
                  'Event Date',
                  style: TextStyle(color: isDark ? Colors.white : Colors.black),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: pickDate,
                  child: Text(
                    DateFormat('MMM d, yyyy').format(selectedDate),
                    style: TextStyle(
                      color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),


            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 20,
                  color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                ),
                const SizedBox(width: 8),
                Text(
                  'Event Time',
                  style: TextStyle(color: isDark ? Colors.white : Colors.black),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: pickTime,
                  child: Text(
                    selectedTime,
                    style: TextStyle(
                      color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),


            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: update,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Update event',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}