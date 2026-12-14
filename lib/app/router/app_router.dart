import 'package:go_router/go_router.dart';
import 'package:nurtory/app/router/tab_shell.dart';
import 'package:nurtory/features/diaper/presentation/diaper_screen.dart';
import 'package:nurtory/features/feed/presentation/feed_screen.dart';
import 'package:nurtory/features/home/presentation/home_screen.dart';
import 'package:nurtory/features/pump/presentation/pump_screen.dart';
import 'package:nurtory/features/sleep/presentation/sleep_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// Paths match the web app.
abstract final class AppRoutes {
  static const home = '/';
  static const feed = '/feed';
  static const diapers = '/diapers';
  static const pump = '/pump';
  static const sleep = '/sleep';
}

/// Kept alive because a new router would send people back to the first tab.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    routes: [
      // Every branch has its own navigator, and all of them stay mounted. That
      // is how a tab keeps its scroll position and open pages.
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => TabShell(shell: shell),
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
