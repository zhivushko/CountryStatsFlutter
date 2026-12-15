import 'package:country_stats_flutter/feature/countrystats/data/Country.dart';

class FavoritesState {
  final List<Country> items;
  final bool isLoading;

  const FavoritesState({
    this.items = const [],
    this.isLoading = true,
  });

  bool isFavorite(String id) {
    final normalized = id.trim().toUpperCase();
    return items.any((item) => item.id.toUpperCase() == normalized);
  }

  FavoritesState copyWith({
    List<Country>? items,
    bool? isLoading,
  }) {
    return FavoritesState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
