import 'package:flutter/cupertino.dart';
import 'package:tasky_u/core/constants/storage_key.dart';
import 'package:tasky_u/core/services/preferences_maneger.dart';

class HomeController with ChangeNotifier {
  String? username = "Default";
  String? userImagePath;

  init() {
    loadUserData();
  }

  void loadUserData() async {
    username = PreferencesManager().getString(StorageKey.username);
    userImagePath = PreferencesManager().getString(StorageKey.userImage);

    notifyListeners();
  }
}