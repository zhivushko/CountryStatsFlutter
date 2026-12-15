import 'package:country_stats_flutter/common/platform/export_result.dart';
import 'package:country_stats_flutter/feature/countrystats/data/Country.dart';
import 'package:country_stats_flutter/feature/countrystats/domain/i_favorites_repository.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/model/favorites/favorites_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final IFavoritesRepository _repository;

  FavoritesCubit(this._repository) : super(const FavoritesState());

  Future<void> load() async {
    emit(state.copyWith(isLoading: true));
    final items = await _repository.getFavorites();
    if (isClosed) return;
    emit(FavoritesState(items: items, isLoading: false));
  }

  Future<void> toggleFavorite(Country country) async {
    final updated = await _repository.toggleFavorite(country);
    if (isClosed) return;
    emit(FavoritesState(items: updated, isLoading: false));
  }

  Future<ExportResult> exportFavorites() => _repository.exportFavorites();
}
