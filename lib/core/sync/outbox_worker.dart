import 'dart:async';

import 'package:nurtory/core/sync/outbox_sender.dart';

/// Decides when to send: at the start, after every new change, and again
/// after a while when the server can't be reached.
class OutboxWorker {
  new(this._sender);

  static const _firstDelay = Duration(seconds: 2);
  static const _longestDelay = Duration(minutes: 5);

  final OutboxSender _sender;

  StreamSubscription<int?>? _changes;
  Timer? _retry;
  Duration _delay = _firstDelay;
  int _newestSeen = 0;
  bool _isSending = false;
  bool _sendAgain = false;
  bool _isStopped = false;

  void start() {
    _changes ??= _sender.watchNewest().listen((newest) {
      // Sending a change also changes the queue. Only react to new ones.
      if (newest == null || newest <= _newestSeen) return;
      _newestSeen = newest;
      unawaited(_send());
    });
  }

  /// Tries now instead of waiting, for example when the app is opened again.
  void retryNow() {
    _delay = _firstDelay;
    unawaited(_send());
  }

  Future<void> stop() async {
    _isStopped = true;
    _retry?.cancel();
    await _changes?.cancel();
  }

  Future<void> _send() async {
    if (_isStopped) return;
    // Two at once would send the same change twice.
    if (_isSending) {
      _sendAgain = true;
      return;
    }
    _isSending = true;
    _retry?.cancel();
    try {
      SendResult result;
      do {
        _sendAgain = false;
        result = await _sender.sendAll();
      } while (_sendAgain && result == SendResult.done && !_isStopped);
      _plan(result);
    } finally {
      _isSending = false;
    }
  }

  void _plan(SendResult result) {
    if (_isStopped) return;
    switch (result) {
      case SendResult.done:
        _delay = _firstDelay;
      case SendResult.serverUnavailable:
        _retry = Timer(_delay, _send);
        final next = _delay * 2;
        _delay = next < _longestDelay ? next : _longestDelay;
      case SendResult.sessionEnded:
        // Waiting doesn't help. Signing in starts a new worker.
        break;
    }
  }
}
