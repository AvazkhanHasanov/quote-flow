import 'package:go_router/go_router.dart';
import 'routes.dart';
import 'package:flutter/material.dart';
import '../../feature/splash/presentation/pages/splash_page.dart';
import '../../feature/splash/presentation/pages/onboarding.dart';
import '../../feature/quotes/presentation/pages/home.dart';
import '../../feature/quotes/presentation/pages/quotes_detail.dart';
import '../../feature/favorites/presentation/page/favorites.dart';
import '../../feature/setting/presentation/pages/settings.dart';
import '../widgets/navigation_wrapper.dart';
import '../injector.dart';

final router = GoRouter(
  initialLocation: Routes.splash,
  routes: [
    GoRoute(
      path: Routes.splash,
      builder: (context, state) => SplashPage(storage: sl()),
    ),
    GoRoute(
      path: Routes.onboarding,
      builder: (context, state) => const OnboardingPage(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return NavigationWrapper(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.home,
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.favorites,
              builder: (context, state) => const FavoritesPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.settings,
              builder: (context, state) => const SettingsPage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: Routes.quoteDetail,
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return QuoteDetailPage(quoteId: id);
      },
    ),
  ],
);
