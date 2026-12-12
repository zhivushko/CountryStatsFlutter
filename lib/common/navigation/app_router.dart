import 'package:country_stats_flutter/common/widgets/AppScaffold.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/view/screens/CountryDetailScreen.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/view/screens/CountryListScreen.dart';
import 'package:country_stats_flutter/feature/countrystats/presentation/view/screens/favorites_screen.dart';
import 'package:country_stats_flutter/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          final location = state.uri.path;
          final l10n = AppLocalizations.of(context)!;

          return AppScaffold(
            showBackButton: location != '/',
            showFavoritesButton: location == '/',
            title: location == '/favorites' ? l10n.favorites : null,
            body: child,
          );
        },
        routes: [
          GoRoute(
            path: '/',
            pageBuilder: (context, state) => _transitionPage(
              key: state.pageKey,
              child: const CountryListScreen(),
            ),
          ),
          GoRoute(
            path: '/favorites',
            pageBuilder: (context, state) => _transitionPage(
              key: state.pageKey,
              child: const FavoritesScreen(),
            ),
          ),
          GoRoute(
            path: '/country/:id',
            pageBuilder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              return _transitionPage(
                key: state.pageKey,
                child: CountryDetailScreen(key: ValueKey(id), id: id),
              );
            },
          ),
        ],
      ),
    ],
  );

  static CustomTransitionPage<void> _transitionPage({
    required LocalKey key,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: key,
      child: child,
      transitionDuration: const Duration(milliseconds: 300),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: animation.drive(
            Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero)
                .chain(CurveTween(curve: Curves.easeInOut)),
          ),
          child: ColoredBox(
            color: Theme.of(context).scaffoldBackgroundColor,
            child: child,
          ),
        );
      },
    );
  }
}
