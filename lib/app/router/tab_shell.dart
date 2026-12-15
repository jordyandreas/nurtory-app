import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/l10n/l10n.dart';

/// The bottom bar around the five tabs.
class TabShell extends StatelessWidget {
  const new({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // On Android, back from another tab goes to the first tab before it leaves
    // the app.
    return PopScope(
      canPop: shell.currentIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) shell.goBranch(0);
      },
      child: Scaffold(
        // Messages belong to the screen, not to this scaffold. Otherwise they
        // would cover the screen's floating button.
        body: ScaffoldMessenger(child: shell),
        bottomNavigationBar: NavigationBar(
          selectedIndex: shell.currentIndex,
          onDestinationSelected: (index) => shell.goBranch(
            index,
            // Tapping the open tab again returns to its first page.
            initialLocation: index == shell.currentIndex,
          ),
          destinations: [
            NavigationDestination(
              icon: const AppIcon(AppIcons.home),
              label: l10n.navHome,
            ),
            NavigationDestination(
              icon: const AppIcon(AppIcons.feed),
              label: l10n.navFeed,
            ),
            NavigationDestination(
              icon: const AppIcon(AppIcons.diaper),
              label: l10n.navDiaper,
            ),
            NavigationDestination(
              icon: const AppIcon(AppIcons.pump),
              label: l10n.navPump,
            ),
            NavigationDestination(
              icon: const AppIcon(AppIcons.sleep),
              label: l10n.navSleep,
            ),
          ],
        ),
      ),
    );
  }
}
