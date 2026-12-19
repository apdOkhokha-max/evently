import 'dart:ffi';

import 'package:evently/core/util/Dialog_util.dart';
import 'package:evently/core/util/Event.dart';
import 'package:evently/core/util/Section.dart';
import 'package:evently/core/util/Section_Item.dart';
import 'package:evently/core/util/firebase_utils.dart';
import 'package:evently/providers/Home_Provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TapSection extends StatefulWidget {
   TapSection({super.key});

  @override
  State<TapSection> createState() => _TapSectionState();
}

class _TapSectionState extends State<TapSection> {
 //  int slectedindex=0;






   List<Section> sectionlist = Section.getAllSection();
   List<Event> events = [];

   @override
  // void initState() {
     //super.initState();
    // getEvents();
  // }
  @override
  Widget build(BuildContext context) {
     var provider = Provider.of<HomeProvider>(context);
    return DefaultTabController(
      length: sectionlist.length,
      child:TabBar(
        isScrollable: true,
          onTap: provider.changeTabindex,

          dividerColor: Color(0x0),
          indicatorColor: Color(0x0),
          labelPadding: EdgeInsets.symmetric(
            horizontal: 8
          ),
          tabAlignment:TabAlignment.start ,
          tabs:
        sectionlist.map(( section ){
         return SectionItem(
             isSlected: provider.tabindex==sectionlist.indexOf(section),
             section: section);
        }).toList()
      ) ,
    );
  }
  /* Future<void> getEvents() async {
     try {
       var collection = FirebaseUtils.getEventCollection();
       var data = await collection.get();
       events.clear();
       for (var e in data.docs) {
         events.add(e.data());
       }
       if (!mounted) return;
       setState(() {});
     } catch (e) {
       if (!mounted) return;
       DialogUtil.showMessage(context: context, message: e.toString());

    }

   */
   }

