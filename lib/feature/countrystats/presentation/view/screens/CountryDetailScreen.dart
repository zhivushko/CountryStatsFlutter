import 'package:country_stats_flutter/common/widgets/cached_data_banner.dart';
import 'package:country_stats_flutter/feature/countrystats/domain/i_network_country_repository.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/bloc/CountryDetailCubit.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/bloc/favorites_cubit.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/model/detail/CountryDetailState.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/view/widgets/invalid_country_screen.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/view/widgets/CountryDetailed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:country_stats_flutter/l10n/app_localizations.dart';

class CountryDetailScreen extends StatelessWidget {
  final String? id;

  const CountryDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CountryDetailCubit(context.read<INetworkCountryRepository>())
            ..loadCountry(id),
      child: _CountryDetailView(id: id),
    );
  }
}

class _CountryDetailView extends StatelessWidget {
  final String? id;

  const _CountryDetailView({required this.id});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CountryDetailCubit>().state;
    final l10n = AppLocalizations.of(context)!;

    return switch (state) {
      CountryDetailLoading() => const Center(child: CircularProgressIndicator()),
      CountryDetailNotFound() => const NotFoundScreen(),
      CountryDetailLoaded(
        :final country,
        :final neighbours,
        :final isFromCache,
      ) => Column(
        children: [
          if (isFromCache)
            CachedDataBanner(
              onRetry: () =>
                  context.read<CountryDetailCubit>().loadCountry(id),
            ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: CountryDetailed(
                country: country,
                neighbours: neighbours,
                onCountryClick: (newId) => context.push('/country/$newId'),
                isFavorite: context
                    .watch<FavoritesCubit>()
                    .state
                    .isFavorite(country.id),
                onToggleFavorite: () =>
                    context.read<FavoritesCubit>().toggleFavorite(country),
              ),
            ),
          ),
        ],
      ),
      CountryDetailError() => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.errorLoad),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () =>
                  context.read<CountryDetailCubit>().loadCountry(id),
              child: Text(l10n.retry),
            ),
          ],
        ),
      ),
    };
  }
}
