import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguagePro extends ChangeNotifier {
  String appLanguage = 'en';

  Future<void> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    appLanguage = prefs.getString('lang') ?? 'en';
    notifyListeners();
  }

  Future<void> changeLanguage(String newLang) async {
    if (appLanguage == newLang) return;
    appLanguage = newLang;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang', newLang);
    notifyListeners();
  }
}