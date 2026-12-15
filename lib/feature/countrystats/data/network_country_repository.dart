import 'dart:math';

import 'package:country_stats_flutter/common/network/load_exception.dart';
import 'package:country_stats_flutter/feature/countrystats/data/Country.dart';
import 'package:country_stats_flutter/feature/countrystats/data/api/world_bank_indicators.dart';
import 'package:country_stats_flutter/feature/countrystats/data/data_sources/i_country_data_source.dart';
import 'package:country_stats_flutter/feature/countrystats/data/data_sources/i_local_country_data_source.dart';
import 'package:country_stats_flutter/feature/countrystats/data/dto/country_dto.dart';
import 'package:country_stats_flutter/feature/countrystats/data/mappers/country_mapper.dart';
import 'package:country_stats_flutter/feature/countrystats/data/mappers/stored_country_mapper.dart';
import 'package:country_stats_flutter/feature/countrystats/domain/country_page.dart';
import 'package:country_stats_flutter/feature/countrystats/domain/i_network_country_repository.dart';

class NetworkCountryRepositoryImpl implements INetworkCountryRepository {
  static const int _defaultPerPage = 20;
  static const int _neighboursLimit = 5;

  final ICountryDataSource _dataSource;
  final ILocalCountryDataSource _localDataSource;

  NetworkCountryRepositoryImpl(this._dataSource, this._localDataSource);

  @override
  Future<CountryPage> getCountries({
    int page = 1,
    int perPage = _defaultPerPage,
    String? filter,
    bool withGdp = false,
  }) async {
    final size = perPage > 0 ? perPage : _defaultPerPage;
    final pageNumber = page < 1 ? 1 : page;
    final needle = (filter ?? '').trim().toLowerCase();

    try {
      if (needle.isNotEmpty) {
        return await _searchCountries(
          needle: needle,
          page: pageNumber,
          perPage: size,
          withGdp: withGdp,
        );
      }

      final pageResult = await _dataSource.getCountriesPage(
        page: pageNumber,
        perPage: size,
      );

      final validDtos = _validCountryDtos(pageResult.items);
      final items = await _enrichBatch(validDtos, withGdp: withGdp);

      await _savePageToCache(items, replace: pageNumber == 1 && !withGdp);

      return CountryPage(
        items: items,
        page: pageResult.page,
        total: items.length,
        hasMore: pageResult.page < pageResult.pages,
        isGdpLoaded: withGdp,
        isFromCache: false,
      );
    } on NetworkLoadException {
      final cachedPage = await _loadCachedPage(
        page: pageNumber,
        perPage: size,
        needle: needle,
      );
      if (cachedPage != null) return cachedPage;
      rethrow;
    }
  }

  @override
  Future<Country?> getCountry(String code) async {
    final result = await getCountryDetails(code);
    return result?.country;
  }

  @override
  Future<({Country country, bool isFromCache})?> getCountryDetails(
    String code,
  ) async {
    final normalized = code.trim().toUpperCase();
    if (normalized.isEmpty) return null;

    try {
      final results = await Future.wait<Object?>([
        _dataSource.getCountry(normalized),
        _dataSource.getCountryIndicator(
          normalized,
          WorldBankIndicators.population,
          date: WorldBankIndicators.year,
        ),
        _dataSource.getCountryIndicator(
          normalized,
          WorldBankIndicators.gdp,
          date: WorldBankIndicators.year,
        ),
        _dataSource.getCountryIndicator(
          normalized,
          WorldBankIndicators.urbanShare,
          date: WorldBankIndicators.year,
        ),
        _dataSource.getCountryIndicator(
          normalized,
          WorldBankIndicators.ruralShare,
          date: WorldBankIndicators.year,
        ),
      ]);

      final dto = results[0] as CountryDto?;
      if (dto == null || dto.isAggregate) return null;

      final country = dto.toModel(
        popularity: (results[1] as num?)?.round(),
        gdp: (results[2] as num?)?.round(),
        urbTot: (results[3] as num?)?.toDouble(),
        rurTot: (results[4] as num?)?.toDouble(),
      );
      await _localDataSource.saveCachedCountry(country.toStoredDto());
      return (country: country, isFromCache: false);
    } on NetworkLoadException {
      final cached = await _localDataSource.getCachedCountry(normalized);
      if (cached != null) {
        return (country: cached.toModel(), isFromCache: true);
      }
      rethrow;
    }
  }

  @override
  Future<List<Country>> getNeighbours(Country country) async {
    final region = country.region;
    if (region == null) return const [];

    try {
      final dtos = await _dataSource.getCountries();
      final sameRegion = _validCountryDtos(dtos)
          .where(
            (dto) =>
                dto.region?.value?.trim() == region &&
                dto.id.trim().toUpperCase() != country.id.toUpperCase(),
          )
          .toList()
        ..sort(_byDtoName);

      final candidates = sameRegion.take(_neighboursLimit).toList(growable: false);
      return await _enrichBatch(candidates, withGdp: true);
    } on NetworkLoadException {
      final cached = await _localDataSource.getCachedCountries();
      final neighbours = cached
          .map((dto) => dto.toModel())
          .where(
            (item) =>
                item.region == region &&
                item.id.toUpperCase() != country.id.toUpperCase(),
          )
          .toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      return neighbours.take(_neighboursLimit).toList(growable: false);
    }
  }

  Future<CountryPage> _searchCountries({
    required String needle,
    required int page,
    required int perPage,
    required bool withGdp,
  }) async {
    final dtos = await _dataSource.getCountries();
    final matched = _validCountryDtos(dtos)
        .where(
          (dto) =>
              dto.name.toLowerCase().contains(needle) ||
              dto.id.toLowerCase().contains(needle) ||
              dto.iso2Code.toLowerCase().contains(needle),
        )
        .toList()
      ..sort(_byDtoName);

    final total = matched.length;
    final start = (page - 1) * perPage;
    final end = min(start + perPage, total);
    final slice =
        start >= total ? const <CountryDto>[] : matched.sublist(start, end);

    final items = await _enrichBatch(slice, withGdp: withGdp);

    return CountryPage(
      items: items,
      page: page,
      total: total,
      hasMore: end < total,
      isGdpLoaded: withGdp,
      isFromCache: false,
    );
  }

  Future<void> _savePageToCache(
    List<Country> items, {
    required bool replace,
  }) async {
    if (items.isEmpty) return;

    final existing = replace
        ? const <Country>[]
        : (await _localDataSource.getCachedCountries())
            .map((dto) => dto.toModel())
            .toList(growable: false);

    final byId = <String, Country>{
      for (final country in existing) country.id.toUpperCase(): country,
    };
    for (final country in items) {
      byId[country.id.toUpperCase()] = country;
    }

    await _localDataSource.saveCachedCountries(
      byId.values.map((country) => country.toStoredDto()).toList(growable: false),
    );
  }

  Future<CountryPage?> _loadCachedPage({
    required int page,
    required int perPage,
    required String needle,
  }) async {
    final cachedDtos = await _localDataSource.getCachedCountries();
    if (cachedDtos.isEmpty) return null;

    var countries = cachedDtos.map((dto) => dto.toModel()).toList();
    if (needle.isNotEmpty) {
      countries = countries
          .where(
            (country) =>
                country.name.toLowerCase().contains(needle) ||
                country.id.toLowerCase().contains(needle) ||
                country.isoCode.toLowerCase().contains(needle),
          )
          .toList();
    }

    final total = countries.length;
    final start = (page - 1) * perPage;
    final end = min(start + perPage, total);
    final items =
        start >= total ? const <Country>[] : countries.sublist(start, end);

    return CountryPage(
      items: items,
      page: page,
      total: total,
      hasMore: end < total,
      isGdpLoaded: true,
      isFromCache: true,
    );
  }

  Future<List<Country>> _enrichBatch(
    List<CountryDto> dtos, {
    required bool withGdp,
  }) async {
    if (dtos.isEmpty) return const [];

    final codes = dtos
        .map((dto) => dto.id.trim().toUpperCase())
        .toList(growable: false);

    final results = await Future.wait([
      _dataSource.getIndicatorValues(
        WorldBankIndicators.population,
        countryCodes: codes,
        date: WorldBankIndicators.year,
      ),
      if (withGdp)
        _dataSource.getIndicatorValues(
          WorldBankIndicators.gdp,
          countryCodes: codes,
          date: WorldBankIndicators.year,
        ),
    ]);

    final populations = results[0];
    final gdps = withGdp ? results[1] : const <String, num>{};

    return dtos
        .map((dto) {
          final code = dto.id.trim().toUpperCase();
          return dto.toModel(
            popularity: populations[code]?.round(),
            gdp: withGdp ? gdps[code]?.round() : null,
          );
        })
        .where((country) => _hasEnoughData(country, withGdp: withGdp))
        .toList(growable: false);
  }

  List<CountryDto> _validCountryDtos(List<CountryDto> dtos) {
    return dtos
        .where(
          (dto) =>
              !dto.isAggregate &&
              dto.name.trim().isNotEmpty &&
              dto.id.trim().isNotEmpty,
        )
        .toList(growable: false);
  }

  bool _hasEnoughData(Country country, {required bool withGdp}) {
    final population = country.popularity;
    if (population == null || population <= 0) return false;
    if (!withGdp) return true;

    final gdp = country.gdp;
    return gdp != null && gdp > 0;
  }

  static int _byDtoName(CountryDto a, CountryDto b) {
    final byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
    return byName != 0 ? byName : a.id.compareTo(b.id);
  }
}
