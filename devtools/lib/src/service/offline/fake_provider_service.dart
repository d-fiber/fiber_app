// Copyright (C) 2026 Fiber
//
// All rights reserved. This script, including its code and logic, is the
// exclusive property of Fiber. Redistribution, reproduction,
// or modification of any part of this script is strictly prohibited
// without prior written permission from Fiber.
//
// Conditions of use:
// - The code may not be copied, duplicated, or used, in whole or in part,
//   for any purpose without explicit authorization.
// - Redistribution of this code, with or without modification, is not
//   permitted unless expressly agreed upon by Fiber.
// - The name "Fiber" and any associated branding, logos, or
//   trademarks may not be used to endorse or promote derived products
//   or services without prior written approval.
//
// Disclaimer:
// THIS SCRIPT AND ITS CODE ARE PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND,
// EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE, OR NON-INFRINGEMENT. IN NO EVENT SHALL
// Fiber BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
// EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING BUT NOT LIMITED TO LOSS OF USE,
// DATA, PROFITS, OR BUSINESS INTERRUPTION) ARISING OUT OF OR RELATED TO THE USE
// OR INABILITY TO USE THIS SCRIPT, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//
// Unauthorized copying or reproduction of this script, in whole or in part,
// is a violation of applicable intellectual property laws and will result
// in legal action.

import 'dart:async';

import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/model/overlay/overlay_status.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:fiber_provider_devtools/src/service/offline/recorded_session.dart';
import 'package:fiber_provider_devtools/src/service/provider_service.dart';
import 'package:fiber_provider_devtools/src/service/provider_unavailable.dart';
import 'package:flutter/foundation.dart';

/// A [ProviderService] that answers from memory, for the tests and the
/// demo mode (`--dart-define=provider_demo=true`).
///
/// It answers with the stats and overlay it is given, often those of a
/// recorded session, and behaves like the runtime for the state it keeps:
/// turning the overlay or `explainRebuilds` on also turns the tracking on.
/// Each request is logged in [calls], so a test can check which service
/// extension a control called, written as the extension name and its
/// `enabled` argument. Set [isRegistered] or [isExplainRebuildsSupported] to
/// false to play an app that cannot answer.
///
/// ```dart
/// final service = FakeProviderService.fromSession(session);
/// await service.setTracking(false);
/// service.calls; // ['setEnabled(false)']
/// ```
final class FakeProviderService implements ProviderService {
  /// Whether `explainRebuilds` can be read and written; when false it
  /// answers `null`.
  bool isExplainRebuildsSupported;

  /// Whether the service extensions answer.
  ///
  /// When false, the requests throw [ProviderUnavailable], like an app
  /// where no `ProviderBuilder` was built yet.
  bool isRegistered;

  /// The requests received, oldest first, such as `setEnabled(true)` or
  /// `overlay(null)`.
  final calls = <String>[];
  StatsSnapshot _stats;
  OverlayStatus _overlay;
  RecordedSession? _session;
  final ValueNotifier<bool> _isConnected;
  final _events = StreamController<ProviderEvent>.broadcast();
  Timer? _replayTimer;
  bool _isExplainingRebuilds = false;

  /// A service answering [stats] and [overlay], connected when
  /// [isConnected].
  FakeProviderService({
    StatsSnapshot stats = StatsSnapshot.empty,
    OverlayStatus overlay = const OverlayStatus(isShown: false),
    bool isConnected = true,
    this.isExplainRebuildsSupported = true,
    this.isRegistered = true,
  }) : _stats = stats,
       _overlay = overlay,
       _isConnected = ValueNotifier(isConnected);

  /// A service answering the stats and overlay of [session], which can post
  /// its events with [emitSession] or [replay].
  factory FakeProviderService.fromSession(RecordedSession session) =>
      FakeProviderService(stats: session.stats, overlay: session.overlay).._session = session;

  @override
  ValueListenable<bool> get isConnected => _isConnected;

  /// Connects or disconnects the fake app.
  set isConnected(bool value) => _isConnected.value = value;

  @override
  Stream<ProviderEvent> get events => _events.stream;

  /// Replaces the answer of `ext.provider.stats`.
  set stats(StatsSnapshot stats) => _stats = stats;

  /// Posts [event] as if the app reported it.
  void emit(ProviderEvent event) => _events.add(event);

  /// Posts an event of [kind] with the payload [data], dated [at] or now,
  /// read like a live event. A kind that is not a `provider` event posts
  /// nothing.
  void emitRaw({required String kind, required Map<String, Object?> data, DateTime? at}) {
    final event = ProviderEvent.fromExtensionEvent(kind: kind, data: data, timestamp: at);
    if (event != null) {
      _events.add(event);
    }
  }

  /// Posts all the events of the recorded session at once, the session
  /// starting at [start] or now. Does nothing without a session.
  void emitSession([DateTime? start]) {
    final session = _session;
    if (session == null) return;
    final at = start ?? DateTime.now();
    for (final recorded in session.events) {
      if (recorded.toEvent(at) case final event?) {
        _events.add(event);
      }
    }
  }

  /// Replays the recorded events in a loop, one every [interval], until
  /// [dispose]. Used by the demo mode; does nothing without events.
  void replay([Duration interval = const Duration(milliseconds: 600)]) {
    final events = _session?.events ?? const [];
    if (events.isEmpty) return;
    var next = 0;
    _replayTimer?.cancel();
    _replayTimer = Timer.periodic(interval, (_) {
      final event = events[next++ % events.length].toEvent(DateTime.now());
      if (event != null && !_events.isClosed) {
        _events.add(event);
      }
    });
  }

  @override
  Future<StatsSnapshot> fetchStats() async {
    _receive('stats');
    return _stats;
  }

  @override
  Future<void> resetStats() async {
    _receive('reset');
    _stats = _stats.cleared();
  }

  @override
  Future<bool> setTracking(bool isEnabled) async {
    _receive('setEnabled($isEnabled)');
    _stats = _stats.withTracking(isEnabled);
    if (!isEnabled) {
      _overlay = _overlay.withShown(false);
    }
    return isEnabled;
  }

  @override
  Future<OverlayStatus> fetchOverlay() async {
    _receive('overlay(null)');
    return _overlay;
  }

  /// Showing the overlay also turns the tracking on, like the runtime.
  @override
  Future<OverlayStatus> setOverlay(bool isShown) async {
    _receive('overlay($isShown)');
    _overlay = _overlay.withShown(isShown);
    if (isShown) {
      _stats = _stats.withTracking(true);
    }
    return _overlay;
  }

  @override
  Future<bool?> fetchExplainRebuilds() async {
    calls.add('explainRebuilds(null)');
    return _isExplainRebuildsAvailable ? _isExplainingRebuilds : null;
  }

  /// Turning `explainRebuilds` on also turns the tracking on, like the
  /// runtime.
  @override
  Future<bool?> setExplainRebuilds(bool isEnabled) async {
    calls.add('explainRebuilds($isEnabled)');
    if (!_isExplainRebuildsAvailable) return null;
    _isExplainingRebuilds = isEnabled;
    if (isEnabled) {
      _stats = _stats.withTracking(true);
    }
    return _isExplainingRebuilds;
  }

  @override
  void dispose() {
    _replayTimer?.cancel();
    unawaited(_events.close());
    _isConnected.dispose();
  }

  /// Whether `explainRebuilds` can be read and written right now.
  bool get _isExplainRebuildsAvailable => isExplainRebuildsSupported && _isConnected.value;

  /// Logs [call] in [calls], then throws [ProviderUnavailable] when the
  /// app is disconnected or not [isRegistered].
  void _receive(String call) {
    calls.add(call);
    if (!_isConnected.value) {
      throw const ProviderUnavailable('No app connected.');
    }
    if (!isRegistered) {
      throw const ProviderUnavailable('ext.provider.* is not registered');
    }
  }
}
