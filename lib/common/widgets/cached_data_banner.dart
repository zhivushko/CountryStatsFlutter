import 'package:country_stats_flutter/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CachedDataBanner extends StatelessWidget {
  final VoidCallback onRetry;

  const CachedDataBanner({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          children: [
            Icon(Icons.cloud_off, color: colors.onSecondaryContainer, size: 20.0),
            const SizedBox(width: 12.0),
            Expanded(
              child: Text(
                l10n.cachedDataNotice,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: colors.onSecondaryContainer),
              ),
            ),
            TextButton(
              onPressed: onRetry,
              child: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
