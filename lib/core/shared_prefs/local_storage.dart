import 'package:shared_preferences/shared_preferences.dart';

class AppLocalStorage {
  static SharedPreferences? _prefs;

  // --- init ---
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // --- SAVE ---
  static Future<void> saveLoginState(bool loggedIn) async {
    await _prefs?.setBool("isLoggedIn", loggedIn);
  }

  static Future<void> saveEmail(String email) async {
    await _prefs?.setString("email", email);
  }

  // --- READ ---
  static bool isLoggedIn() {
    return _prefs?.getBool("isLoggedIn") ?? false;
  }

  static String? getEmail() {
    return _prefs?.getString("email");
  }

  // --- CLEAR ---
  static Future<void> clear() async {
    await _prefs?.clear();
  }
}
