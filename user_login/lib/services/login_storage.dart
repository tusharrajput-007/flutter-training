import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';

class LoginStorage {
  Future<void> saveUserId(int id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(kUserIdKey, id);
  }

  Future<int?> getUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getInt(kUserIdKey);
  }

  Future<void> clearUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(kUserIdKey);
  }
}
