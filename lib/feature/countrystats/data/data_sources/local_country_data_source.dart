import 'dart:convert';

import 'package:country_stats_flutter/feature/countrystats/data/data_sources/i_local_country_data_source.dart';
import 'package:country_stats_flutter/feature/countrystats/data/dto/stored_country_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalCountryDataSource implements ILocalCountryDataSource {
  static const String _cachedCountriesKey = 'cached_countries';
  static const String _cachedDetailsKey = 'cached_country_details';
  static const String _favoritesKey = 'favorite_countries';

  final SharedPreferencesAsync _prefs;

  LocalCountryDataSource([SharedPreferencesAsync? prefs])
      : _prefs = prefs ?? SharedPreferencesAsync();

  @override
  Future<List<StoredCountryDto>> getCachedCountries() =>
      _readList(_cachedCountriesKey);

  @override
  Future<void> saveCachedCountries(List<StoredCountryDto> countries) =>
      _writeList(_cachedCountriesKey, countries);

  @override
  Future<StoredCountryDto?> getCachedCountry(String code) async {
    final normalized = code.trim().toUpperCase();
    if (normalized.isEmpty) return null;

    final map = await _readDetailsMap();
    return map[normalized];
  }

  @override
  Future<void> saveCachedCountry(StoredCountryDto country) async {
    final normalized = country.id.trim().toUpperCase();
    if (normalized.isEmpty) return;

    final map = await _readDetailsMap();
    map[normalized] = country;

    final encoded = jsonEncode(
      map.map((key, value) => MapEntry(key, value.toJson())),
    );
    await _prefs.setString(_cachedDetailsKey, encoded);
  }

  @override
  Future<List<StoredCountryDto>> getFavorites() => _readList(_favoritesKey);

  @override
  Future<void> saveFavorites(List<StoredCountryDto> favorites) =>
      _writeList(_favoritesKey, favorites);

  Future<List<StoredCountryDto>> _readList(String key) async {
    try {
      final raw = await _prefs.getString(key);
      if (raw == null || raw.isEmpty) return const [];

      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];

      return decoded
          .whereType<Map<String, dynamic>>()
          .map(StoredCountryDto.fromJson)
          .toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  Future<void> _writeList(String key, List<StoredCountryDto> items) async {
    final encoded = jsonEncode(
      items.map((item) => item.toJson()).toList(growable: false),
    );
    await _prefs.setString(key, encoded);
  }

  Future<Map<String, StoredCountryDto>> _readDetailsMap() async {
    try {
      final raw = await _prefs.getString(_cachedDetailsKey);
      if (raw == null || raw.isEmpty) return {};

      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return {};

      final result = <String, StoredCountryDto>{};
      for (final entry in decoded.entries) {
        final value = entry.value;
        if (value is Map<String, dynamic>) {
          result[entry.key] = StoredCountryDto.fromJson(value);
        }
      }
      return result;
    } catch (_) {
      return {};
    }
  }
}
