import 'package:evently/core/util/My_User.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  MyUser? CurrentUser;
  void updateUser(MyUser newUser){
    CurrentUser=newUser;
    notifyListeners();
  }

}