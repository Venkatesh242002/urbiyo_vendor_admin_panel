import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:material_ui/material_ui.dart' as m;
import 'package:shared_preferences/shared_preferences.dart';

class AppThemePreference {
  static const String _themeModeKey = 'app_theme_mode';

  static final ValueNotifier<m.ThemeMode> themeModeNotifier =
      ValueNotifier<m.ThemeMode>(m.ThemeMode.light);

  static Future<m.ThemeMode> load() async {
    final prefs = await SharedPreferences.getInstance();

    final String? savedMode = prefs.getString(_themeModeKey);

    final m.ThemeMode mode;

    switch (savedMode) {
      case 'light':
        mode = m.ThemeMode.light;
        break;

      case 'dark':
        mode = m.ThemeMode.dark;
        break;

      case 'system':
        mode = m.ThemeMode.system;
        break;

      default:
        mode = m.ThemeMode.light;
    }

    themeModeNotifier.value = mode;

    return mode;
  }

  static Future<void> save(m.ThemeMode mode) async {
    // Update the theme immediately.
    themeModeNotifier.value = mode;

    final prefs = await SharedPreferences.getInstance();

    final String value;

    switch (mode) {
      case m.ThemeMode.light:
        value = 'light';
        break;

      case m.ThemeMode.dark:
        value = 'dark';
        break;

      case m.ThemeMode.system:
        value = 'system';
        break;
    }

    await prefs.setString(_themeModeKey, value);
  }
}
