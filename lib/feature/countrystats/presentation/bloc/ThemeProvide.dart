import 'package:country_stats_flutter/common/settings/settings_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeProvider extends Cubit<ThemeMode> {
  final SettingsStorage _storage;

  ThemeProvider(this._storage) : super(_storage.loadThemeMode());

  Future<void> toggleTheme() async {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(next);
    await _storage.saveThemeMode(next);
  }
}
