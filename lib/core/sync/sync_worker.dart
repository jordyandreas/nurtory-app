import 'dart:async';

import 'package:nurtory/core/sync/outbox_sender.dart';
import 'package:nurtory/core/sync/server_puller.dart';
import 'package:nurtory/core/sync/sync_server.dart';

/// Decides when to sync: everything at the start and on [syncNow], only
/// sending after a new change, and again after a while when the server can't
/// be reached.
///
/// It does one thing at a time. The outbox is sent first, so the pull already
/// contains those changes.
class SyncWorker {
  new(this._sender, this._puller);

  static const _firstDelay = Duration(seconds: 2);
  static const _longestDelay = Duration(minutes: 5);

  final OutboxSender _sender;
  final ServerPuller _puller;

  StreamSubscription<int?>? _changes;
  Timer? _retry;
  Duration _delay = _firstDelay;
  int _newestSeen = 0;
  bool _needsPull = false;
  bool _isRunning = false;
  bool _runAgain = false;
  bool _isStopped = false;

  void start() {
    if (_changes != null) return;
    _changes = _sender.watchNewest().listen((newest) {
      // Sending a change also changes the queue. Only react to new ones.
      if (newest == null || newest <= _newestSeen) return;
      _newestSeen = newest;
      unawaited(_run());
    });
    syncNow();
  }

  /// Sends and pulls now instead of waiting, for example when the app is
  /// opened again.
  void syncNow() {
    _delay = _firstDelay;
    _needsPull = true;
    unawaited(_run());
  }

  Future<void> stop() async {
    _isStopped = true;
    _retry?.cancel();
    await _changes?.cancel();
  }

  Future<void> _run() async {
    if (_isStopped) return;
    if (_isRunning) {
      _runAgain = true;
      return;
    }
    _isRunning = true;
    _retry?.cancel();
    try {
      SyncResult result;
      do {
        _runAgain = false;
        result = await _sendAndPull();
      } while (_runAgain && result == SyncResult.done && !_isStopped);
      _plan(result);
    } finally {
      _isRunning = false;
    }
  }

  Future<SyncResult> _sendAndPull() async {
    final sent = await _sender.sendAll();
    if (sent != SyncResult.done || !_needsPull || _isStopped) return sent;
    // Cleared before the pull, so a syncNow() during it asks for another one.
    _needsPull = false;
    final pulled = await _puller.pullAll();
    if (pulled != SyncResult.done) _needsPull = true;
    return pulled;
  }

  void _plan(SyncResult result) {
    if (_isStopped) return;
    switch (result) {
      case SyncResult.done:
        _delay = _firstDelay;
      case SyncResult.serverUnavailable:
        _retry = Timer(_delay, _run);
        final next = _delay * 2;
        _delay = next < _longestDelay ? next : _longestDelay;
      case SyncResult.sessionEnded:
        // Waiting doesn't help. Signing in starts a new worker.
        break;
    }
  }
}
