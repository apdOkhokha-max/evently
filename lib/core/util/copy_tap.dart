import 'package:evently/core/util/Section.dart';
import 'package:evently/core/util/Section_Item.dart';
import 'package:flutter/material.dart';

class CopyTap extends StatefulWidget {
  CopyTap({super.key});

  @override
  State<CopyTap> createState() => _TapSectionState();
}

class _TapSectionState extends State<CopyTap> {
  int slectedindex=0;






  List<Section>sectionlist=Section.getSection();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: sectionlist.length,
      child:TabBar(
          isScrollable: true,
          onTap: (index) {
            slectedindex=index;
            setState(() {

            });
          },
          dividerColor: Color(0x0),
          indicatorColor: Color(0x0),
          labelPadding: EdgeInsets.symmetric(
              horizontal: 8
          ),
          tabAlignment:TabAlignment.start ,
          tabs:
          sectionlist.map(( section ){
            return SectionItem(
                isSlected: slectedindex==sectionlist.indexOf(section),
                section: section);
          }).toList()
      ) ,
    );
  }
}
