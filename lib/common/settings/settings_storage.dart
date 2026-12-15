import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  static const String _themeKey = 'theme_mode';
  static const String _localeKey = 'locale_code';

  final SharedPreferencesWithCache _prefs;

  SettingsStorage._(this._prefs);

  static Future<SettingsStorage> create() async {
    final prefs = await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {_themeKey, _localeKey},
      ),
    );
    return SettingsStorage._(prefs);
  }

  ThemeMode loadThemeMode() {
    return switch (_prefs.getString(_themeKey)) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> saveThemeMode(ThemeMode mode) {
    return _prefs.setString(_themeKey, mode.name);
  }

  Locale loadLocale() {
    final code = _prefs.getString(_localeKey);
    return code == 'ru' ? const Locale('ru') : const Locale('en');
  }

  Future<void> saveLocale(Locale locale) {
    return _prefs.setString(_localeKey, locale.languageCode);
  }
}
