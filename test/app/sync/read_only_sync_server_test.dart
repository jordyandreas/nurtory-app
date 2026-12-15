import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/app/sync/read_only_sync_server.dart';
import 'package:nurtory/core/sync/sync_server.dart';

import '../../helpers/fake_sync_server.dart';

void main() {
  test('reads pass, but no write reaches the server', () async {
    final server = FakeSyncServer();
    final readOnly = ReadOnlySyncServer(server);

    await readOnly.fetchPage('feed_logs', userId: 'user-1');
    await expectLater(
      readOnly.save('feed_logs', {'id': 'a', 'user_id': 'user-1'}),
      throwsA(isA<ServerUnavailable>()),
    );
    await expectLater(
      readOnly.delete('feed_logs', userId: 'user-1', id: 'a'),
      throwsA(isA<ServerUnavailable>()),
    );

    expect(server.requests, ['fetch after null']);
  });
}
