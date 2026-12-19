import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

import '../core/util/Section.dart';

class HomeProvider extends ChangeNotifier {
  int tabindex = 0;
  String? selectedName;

  void changeTabindex(int index) {
    tabindex = index;
    selectedName = index == 0 ? null : Section.getAllSection()[index].nameEn;
    notifyListeners();
  }
}