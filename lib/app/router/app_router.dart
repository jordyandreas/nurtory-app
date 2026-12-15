import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:nurtory/app/router/tab_shell.dart';
import 'package:nurtory/features/auth/auth_providers.dart';
import 'package:nurtory/features/auth/presentation/login_screen.dart';
import 'package:nurtory/features/diaper/presentation/diaper_screen.dart';
import 'package:nurtory/features/feed/presentation/feed_screen.dart';
import 'package:nurtory/features/home/presentation/home_screen.dart';
import 'package:nurtory/features/pump/presentation/pump_screen.dart';
import 'package:nurtory/features/sleep/presentation/sleep_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// Paths match the web app.
abstract final class AppRoutes {
  static const login = '/login';
  static const home = '/';
  static const feed = '/feed';
  static const diapers = '/diapers';
  static const pump = '/pump';
  static const sleep = '/sleep';
}

/// Where to go instead of [uri], or null to stay.
@visibleForTesting
String? authRedirect({required bool signedIn, required Uri uri}) {
  final atLogin = uri.path == AppRoutes.login;

  if (!signedIn) {
    if (atLogin) return null;
    if (uri.path == AppRoutes.home) return AppRoutes.login;
    return Uri(
      path: AppRoutes.login,
      queryParameters: {'from': uri.toString()},
    ).toString();
  }

  if (!atLogin) return null;
  return uri.queryParameters['from'] ?? AppRoutes.home;
}

/// Kept alive because a new router would send people back to the first tab.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // The router checks `redirect` again whenever the user changes, so signing
  // in, signing out, and an ended session all move to the right screen.
  final user = ValueNotifier(ref.read(currentUserProvider));
  ref
    ..listen(currentUserProvider, (_, next) => user.value = next)
    ..onDispose(user.dispose);

  final router = GoRouter(
    refreshListenable: user,
    redirect: (_, state) =>
        authRedirect(signedIn: user.value != null, uri: state.uri),
    routes: [
      GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginScreen()),
      // Every branch has its own navigator, and all of them stay mounted. That
      // is how a tab keeps its scroll position and open pages.
      StatefulShellRoute(
        builder: (_, _, shell) => TabShell(shell: shell),
        navigatorContainerBuilder: (_, shell, tabs) =>
            TabStack(index: shell.currentIndex, tabs: tabs),
        // The order must match the destinations in TabShell.
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (_, _) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.feed,
                builder: (_, _) => const FeedScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.diapers,
                builder: (_, _) => const DiaperScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.pump,
                builder: (_, _) => const PumpScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.sleep,
                builder: (_, _) => const SleepScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}
