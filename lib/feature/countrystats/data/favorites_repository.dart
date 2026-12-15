import 'dart:convert';

import 'package:country_stats_flutter/common/platform/export_result.dart';
import 'package:country_stats_flutter/common/platform/file_export.dart';
import 'package:country_stats_flutter/feature/countrystats/data/Country.dart';
import 'package:country_stats_flutter/feature/countrystats/data/data_sources/i_local_country_data_source.dart';
import 'package:country_stats_flutter/feature/countrystats/data/mappers/stored_country_mapper.dart';
import 'package:country_stats_flutter/feature/countrystats/domain/i_favorites_repository.dart';

class FavoritesRepository implements IFavoritesRepository {
  static const String _exportFileName = 'favorite_countries.json';

  final ILocalCountryDataSource _localDataSource;

  FavoritesRepository(this._localDataSource);

  @override
  Future<List<Country>> getFavorites() async {
    final dtos = await _localDataSource.getFavorites();
    return dtos.map((dto) => dto.toModel()).toList(growable: false);
  }

  @override
  Future<List<Country>> toggleFavorite(Country country) async {
    final current = await getFavorites();
    final targetId = country.id.trim().toUpperCase();
    final exists = current.any((item) => item.id.toUpperCase() == targetId);

    final updated = exists
        ? current
            .where((item) => item.id.toUpperCase() != targetId)
            .toList(growable: false)
        : [country, ...current];

    await _localDataSource.saveFavorites(
      updated.map((item) => item.toStoredDto()).toList(growable: false),
    );
    return updated;
  }

  @override
  Future<ExportResult> exportFavorites() async {
    final dtos = await _localDataSource.getFavorites();
    const encoder = JsonEncoder.withIndent('  ');
    final content = encoder.convert(
      dtos.map((dto) => dto.toJson()).toList(growable: false),
    );
    return exportTextFile(fileName: _exportFileName, content: content);
  }
}
