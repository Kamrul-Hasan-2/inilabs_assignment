import 'package:shared_preferences/shared_preferences.dart';

class Pref {
  static late SharedPreferences _preferences;

  static const String _keyUsername = 'username';
  static const String _keyThemeMode = 'theme_mode';

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  // Save username
  static Future<void> saveUsername(String username) async {
    await _preferences.setString(_keyUsername, username);
  }

  // Get username
  static String? getUsername() {
    return _preferences.getString(_keyUsername);
  }

  // Save theme mode
  static Future<void> saveThemeMode(bool isDarkMode) async {
    await _preferences.setBool(_keyThemeMode, isDarkMode);
  }

  // Get theme mode
  static bool getThemeMode() {
    return _preferences.getBool(_keyThemeMode) ?? false;
  }

  // Remove all values
  static Future<void> removeAllValue() async {
    await _preferences.clear();
  }

  // Remove username
  static Future<void> removeUsername() async {
    await _preferences.remove(_keyUsername);
  }
}
