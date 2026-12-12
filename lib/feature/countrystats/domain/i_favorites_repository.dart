import 'package:country_stats_flutter/feature/countrystats/data/Country.dart';

abstract interface class IFavoritesRepository {
  Future<List<Country>> getFavorites();
  Future<List<Country>> toggleFavorite(Country country);
}
