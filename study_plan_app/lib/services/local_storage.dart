import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static SharedPreferences? prefs;

  static Future init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future setLoggedIn(bool value) async {
    await prefs?.setBool("isLoggedIn", value);
  }

  static bool isLoggedIn() {
    return prefs?.getBool("isLoggedIn") ?? false;
  }

  static Future saveUser(String email, String name) async {
    await prefs?.setString("email", email);
    await prefs?.setString("name", name);
  }

  static String getEmail() {
    return prefs?.getString("email") ?? "";
  }

  static String getName() {
    return prefs?.getString("name") ?? "";
  }

  static Future logout() async {
    await prefs?.clear();
  }
}
