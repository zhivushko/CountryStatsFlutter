import 'package:flutter/material.dart';
import 'package:country_stats_flutter/feature/countrystats/data/Country.dart';
import 'package:country_stats_flutter/l10n/app_localizations.dart';
import 'CountryList.dart';
import 'StatBlock.dart';
import 'UrbGraphic.dart';

class CountryDetailed extends StatelessWidget {
  final Country country;
  final List<Country> neighbours;
  final void Function(String id) onCountryClick;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const CountryDetailed({
    super.key,
    required this.country,
    required this.neighbours,
    required this.onCountryClick,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                country.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            IconButton(
              onPressed: onToggleFavorite,
              icon: Icon(isFavorite ? Icons.star : Icons.star_border),
              tooltip:
                  isFavorite ? l10n.removeFromFavorites : l10n.addToFavorites,
            ),
          ],
        ),
        const SizedBox(height: 16.0),

        StatBlock(country: country),
        const SizedBox(height: 16.0),

        if (country.urbTot != null && country.rurTot != null)
          UrbGraphic(urbTot: country.urbTot!, rurTot: country.rurTot!),

        if (neighbours.isNotEmpty) ...[
          const SizedBox(height: 16.0),
          Text(
            '${l10n.countryNeighbours}:',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16.0),
          CountryList(
            countries: neighbours,
            onCountryClick: onCountryClick,
            isScrollable: false,
          ),
        ],
      ],
    );
  }
}
