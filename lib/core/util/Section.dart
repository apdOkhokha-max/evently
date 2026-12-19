import 'package:evently/photos/App_photos.dart';
import 'package:flutter/material.dart';

class Section {
  int id;
  String nameAr;
  String nameEn;
  String imagelight;
  String imageDark;
  IconData icon;
  Section({
    required this.icon,required this.id,required this.imageDark
    ,required this.imagelight,required this.nameAr,required this.nameEn
});
  static List<Section> getAllSection(){
    return[
       Section(icon: Icons.grid_view_outlined,
           id: 0,
           imageDark: '',
           imagelight: '',
           nameAr:  'الكل',
           nameEn: 'All'
       ),
      Section(icon: Icons.directions_bike_outlined,
          id: 1,
          imageDark: AppPhotos.DarkSport,
          imagelight: AppPhotos.Sport,
          nameAr:  'الرياضه',
          nameEn: 'Sport'
      ), Section(icon: Icons.laptop_mac,
          id: 2,
          imageDark: AppPhotos.darkmeeting,
          imagelight: AppPhotos.meeting,
          nameAr:  'اجتماع',
          nameEn: 'meeting'
      ), Section(icon: Icons.cake,
          id: 3,
          imageDark: AppPhotos.birthday,
          imagelight: AppPhotos.darkbirthday,
          nameAr:  'عيدميلاد',
          nameEn: 'birthday'
      ), Section(icon: Icons.menu_book_outlined,
          id: 4,
          imageDark: AppPhotos.Darkbook,
          imagelight: AppPhotos.book,
          nameAr:  'نادي الكتاب',
          nameEn: 'Book club'
      ), Section(icon: Icons.menu_rounded,
          id: 5,
          imageDark: AppPhotos.DarkExihbition,
          imagelight: AppPhotos.Exihbition,
          nameAr:  'المعرض',
          nameEn: 'Exhibition'
      )

    ];
  }
  static List<Section>getSection()=>getAllSection().sublist(1);

  String getname(String languagecode)=>languagecode=='Ar'?nameAr:nameEn;
  String getimage(bool isdark)=>isdark?imageDark:imagelight;
}