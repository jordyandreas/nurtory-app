import 'package:flutter/widgets.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/supabase/supabase.dart';
import 'package:nurtory/core/sync/online.dart';
import 'package:nurtory/core/sync/outbox_sender.dart';
import 'package:nurtory/core/sync/server_puller.dart';
import 'package:nurtory/core/sync/supabase_sync_server.dart';
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:nurtory/core/sync/sync_table.dart';
import 'package:nurtory/core/sync/sync_worker.dart';
import 'package:nurtory/features/auth/auth_providers.dart';
import 'package:nurtory/features/feed/data/feed_sync_table.dart';
import 'package:nurtory/features/pump/data/pump_sync_table.dart';
import 'package:nurtory/features/sleep/data/sleep_sync_table.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sync_providers.g.dart';

@Riverpod(keepAlive: true)
SyncServer syncServer(Ref ref) =>
    SupabaseSyncServer(ref.watch(supabaseClientProvider));

/// Syncs the signed-in account while the app is open, and again each time the
/// user comes back to it. Another account gets another worker.
@Riverpod(keepAlive: true)
void sync(Ref ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return;

  final database = ref.watch(appDatabaseProvider);
  final server = ref.watch(syncServerProvider);
  // Every table that is synced. A new feature adds its own here.
  final tables = <SyncTable>[
    FeedSyncTable(database),
    PumpSyncTable(database),
    SleepSyncTable(database),
  ];
  final worker = SyncWorker(
    OutboxSender(database, server, userId: user.id, tables: tables),
    ServerPuller(server, userId: user.id, tables: tables),
  )..start();
  ref.onDispose(worker.stop);

  final lifecycle = AppLifecycleListener(onResume: worker.syncNow);
  ref
    ..onDispose(lifecycle.dispose)
    // Otherwise changes made offline wait for the next retry, up to minutes.
    ..listen(onlineProvider, (previous, next) {
      if (previous?.value == false && next.value == true) worker.syncNow();
    });
}
