import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/pref_const.dart';

class ThemeController extends GetxController {
  final _isDarkMode = false.obs;
  
  bool get isDarkMode => _isDarkMode.value;
  
  ThemeMode get themeMode => _isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  @override
  void onInit() {
    super.onInit();
    _loadThemeMode();
  }

  void _loadThemeMode() {
    _isDarkMode.value = Pref.getThemeMode();
  }

  void toggleTheme() {
    _isDarkMode.value = !_isDarkMode.value;
    Pref.saveThemeMode(_isDarkMode.value);
    Get.changeThemeMode(themeMode);
  }

  void setThemeMode(bool isDark) {
    _isDarkMode.value = isDark;
    Pref.saveThemeMode(isDark);
    Get.changeThemeMode(themeMode);
  }
}
