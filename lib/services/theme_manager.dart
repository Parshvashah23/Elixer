import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeManager {
  static final ThemeManager _instance = ThemeManager._internal();
  factory ThemeManager() => _instance;
  ThemeManager._internal();

  final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(ThemeMode.dark);

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final isLight = prefs.getBool('isLightMode') ?? false;
    themeModeNotifier.value = isLight ? ThemeMode.light : ThemeMode.dark;
  }

  void toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    if (themeModeNotifier.value == ThemeMode.dark) {
      themeModeNotifier.value = ThemeMode.light;
      await prefs.setBool('isLightMode', true);
    } else {
      themeModeNotifier.value = ThemeMode.dark;
      await prefs.setBool('isLightMode', false);
    }
  }

  bool get isLightMode => themeModeNotifier.value == ThemeMode.light;
}
