import 'package:country_stats_flutter/feature/countrystats/data/Country.dart';
import 'package:country_stats_flutter/feature/countrystats/data/dto/stored_country_dto.dart';

extension CountryToStoredDtoMapper on Country {
  StoredCountryDto toStoredDto() {
    return StoredCountryDto(
      id: id,
      isoCode: isoCode,
      name: name,
      popularity: popularity,
      capital: capital,
      region: region,
      urbTot: urbTot,
      rurTot: rurTot,
      gdp: gdp,
    );
  }
}

extension StoredCountryDtoMapper on StoredCountryDto {
  Country toModel() {
    return Country(
      id: id,
      isoCode: isoCode,
      name: name,
      popularity: popularity,
      capital: capital,
      region: region,
      urbTot: urbTot,
      rurTot: rurTot,
      gdp: gdp,
    );
  }
}
