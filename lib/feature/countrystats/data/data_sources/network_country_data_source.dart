import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:country_stats_flutter/common/network/load_exception.dart';
import 'package:country_stats_flutter/feature/countrystats/data/api/world_bank_api.dart';
import 'package:country_stats_flutter/feature/countrystats/data/dto/country_dto.dart';
import 'package:country_stats_flutter/feature/countrystats/data/dto/indicator_row_dto.dart';
import 'package:country_stats_flutter/feature/countrystats/data/data_sources/i_country_data_source.dart';

class NetworkCountryDataSource implements ICountryDataSource {
  static const int _maxPages = 50;

  final WorldBankApi _api;

  NetworkCountryDataSource(this._api);

  @override
  Future<({List<CountryDto> items, int page, int pages})> getCountriesPage({
    int page = 1,
    int perPage = 20,
  }) => _guard(() => _api.getCountriesPage(page: page, perPage: perPage));

  @override
  Future<List<CountryDto>> getCountries() => _guard(() async {
    final countries = <CountryDto>[];
    var page = 1;
    var pages = 1;

    do {
      final result = await _api.getCountriesPage(page: page);
      countries.addAll(result.items);
      pages = result.pages;
      page++;
    } while (page <= pages && page <= _maxPages);

    return countries;
  });

  @override
  Future<Map<String, num>> getIndicatorValues(
    String indicatorCode, {
    List<String>? countryCodes,
    String? date,
  }) {
    if (countryCodes != null && countryCodes.isEmpty) {
      return Future.value(const {});
    }

    return _guard(() async {
      final values = <String, num>{};
      final joinedCodes = countryCodes?.join(';');
      var page = 1;
      var pages = 1;

      do {
        final result = await _api.getIndicatorPage(
          indicatorCode,
          countryCodes: joinedCodes,
          page: page,
          date: date,
        );
        _collectValues(result.items, values);
        pages = result.pages;
        page++;
      } while (page <= pages && page <= _maxPages);

      return values;
    });
  }

  @override
  Future<CountryDto?> getCountry(String code) =>
      _guard(() => _api.getCountry(code));

  @override
  Future<num?> getCountryIndicator(
    String countryCode,
    String indicatorCode, {
    String? date,
  }) => _guard(
    () => _api.getCountryIndicator(countryCode, indicatorCode, date: date),
  );

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (error) {
      throw _fromDio(error);
    } on CheckedFromJsonException {
      throw const ServerLoadException();
    } on FormatException {
      throw const ServerLoadException();
    }
  }

  LoadException _fromDio(DioException error) => switch (error.type) {
    DioExceptionType.badResponse => const ServerLoadException(),
    DioExceptionType.unknown when error.error is FormatException =>
      const ServerLoadException(),
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.transformTimeout ||
    DioExceptionType.connectionError ||
    DioExceptionType.badCertificate ||
    DioExceptionType.cancel ||
    DioExceptionType.unknown => const NetworkLoadException(),
  };

  void _collectValues(List<IndicatorRowDto> rows, Map<String, num> target) {
    for (final row in rows) {
      final value = row.value;
      final code = row.countryIso3Code?.trim().toUpperCase();

      if (value == null || code == null || code.isEmpty) continue;

      target[code] = value;
    }
  }
}
