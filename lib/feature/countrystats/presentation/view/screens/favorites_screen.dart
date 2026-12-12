import 'package:country_stats_flutter/feature/countrystats/presentation/bloc/favorites_cubit.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/view/widgets/CountryList.dart';
import 'package:country_stats_flutter/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = context.watch<FavoritesCubit>().state;

    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            l10n.favoritesEmpty,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      );
    }

    return CountryList(
      countries: state.items,
      onCountryClick: (id) => context.push('/country/$id'),
    );
  }
}
