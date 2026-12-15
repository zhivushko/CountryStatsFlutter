import 'package:country_stats_flutter/feature/countrystats/data/dto/stored_country_dto.dart';

abstract interface class ILocalCountryDataSource {
  Future<List<StoredCountryDto>> getCachedCountries();
  Future<void> saveCachedCountries(List<StoredCountryDto> countries);

  Future<StoredCountryDto?> getCachedCountry(String code);
  Future<void> saveCachedCountry(StoredCountryDto country);

  Future<List<StoredCountryDto>> getFavorites();
  Future<void> saveFavorites(List<StoredCountryDto> favorites);
}
