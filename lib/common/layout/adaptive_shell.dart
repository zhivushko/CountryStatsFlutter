import 'package:country_stats_flutter/common/widgets/AppScaffold.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/view/screens/CountryListScreen.dart';
import 'package:country_stats_flutter/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

const double kWideLayoutBreakpoint = 840.0;

bool isWideLayout(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= kWideLayoutBreakpoint;

class AdaptiveShell extends StatelessWidget {
  final String location;
  final Widget child;

  const AdaptiveShell({
    super.key,
    required this.location,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final wide = isWideLayout(context);
    final isHome = location == '/';
    final isFavorites = location == '/favorites';

    if (!wide) {
      return AppScaffold(
        showBackButton: !isHome,
        showFavoritesButton: isHome,
        title: isFavorites ? l10n.favorites : null,
        body: child,
      );
    }

    return AppScaffold(
      showBackButton: isFavorites,
      showFavoritesButton: !isFavorites,
      title: isFavorites ? l10n.favorites : null,
      body: Row(
        children: [
          const SizedBox(
            width: 380.0,
            child: CountryListScreen(),
          ),
          const VerticalDivider(width: 1.0, thickness: 1.0),
          Expanded(
            child: isHome
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Text(
                        l10n.selectCountryHint,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  )
                : child,
          ),
        ],
      ),
    );
  }
}
