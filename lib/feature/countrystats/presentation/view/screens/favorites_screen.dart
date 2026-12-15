import 'package:country_stats_flutter/common/platform/export_result.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/bloc/favorites_cubit.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/view/widgets/CountryList.dart';
import 'package:country_stats_flutter/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  Future<void> _export(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final result = await context.read<FavoritesCubit>().exportFavorites();

    final text = switch (result) {
      ExportDownloaded(:final fileName) => l10n.exportDownloaded(fileName),
      ExportSavedToPath(:final path) => l10n.exportSaved(path),
      ExportUnsupported() => l10n.exportUnsupported,
      ExportFailure(:final message) => l10n.exportError(message),
    };

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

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

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 4.0),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => _export(context),
              icon: const Icon(Icons.download),
              label: Text(l10n.exportFavorites),
            ),
          ),
        ),
        Expanded(
          child: CountryList(
            countries: state.items,
            onCountryClick: (id) => context.push('/country/$id'),
          ),
        ),
      ],
    );
  }
}
