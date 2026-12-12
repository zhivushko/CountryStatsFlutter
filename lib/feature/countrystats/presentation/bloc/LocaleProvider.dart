import 'package:country_stats_flutter/common/settings/settings_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocaleProvider extends Cubit<Locale> {
  final SettingsStorage _storage;

  LocaleProvider(this._storage) : super(_storage.loadLocale());

  Future<void> toggleLocale() async {
    final next =
        state.languageCode == 'en' ? const Locale('ru') : const Locale('en');
    emit(next);
    await _storage.saveLocale(next);
  }
}
