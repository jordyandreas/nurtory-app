import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/features/auth/auth_providers.dart';
import 'package:nurtory/l10n/l10n.dart';

class AccountButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
    icon: const Icon(Icons.person_outline),
    tooltip: context.l10n.accountTitle,
    onPressed: () => showModalBottomSheet<void>(
      context: context,
      // Cover the bottom bar, so no tab can be tapped behind the sheet.
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const _AccountSheet(),
    ),
  );
}

class _AccountSheet extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: Gap.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Gap.lg,
                vertical: Gap.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.accountTitle, style: theme.textTheme.titleLarge),
                  Text(
                    ref.watch(currentUserProvider)?.email ?? '',
                    style: theme.textTheme.bodyMedium!.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: Text(l10n.accountSignOut),
              onTap: () async {
                final currentUser = ref.read(currentUserProvider.notifier);
                final userId = ref.read(currentUserProvider)?.id;
                final unsent = userId == null
                    ? 0
                    : await ref.read(appDatabaseProvider).unsentCount(userId);
                if (!context.mounted) return;
                if (unsent > 0 && !await _confirmLosing(context, unsent)) {
                  return;
                }
                if (!context.mounted) return;
                Navigator.pop(context);
                await currentUser.signOut();
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Signing out removes the account's logs from this phone, the ones that
/// never reached the server included.
Future<bool> _confirmLosing(BuildContext context, int unsent) async {
  final l10n = context.l10n;
  final agreed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.signOutUnsentTitle(unsent)),
      content: Text(l10n.signOutUnsentBody(unsent)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          onPressed: () => Navigator.pop(context, true),
          child: Text(l10n.signOutAnyway),
        ),
      ],
    ),
  );
  return agreed ?? false;
}
