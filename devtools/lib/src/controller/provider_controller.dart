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

import 'package:fiber_provider_devtools/src/controller/graph/graph_layout.dart';
import 'package:fiber_provider_devtools/src/controller/timeline/event_notifier_resolver.dart';
import 'package:fiber_provider_devtools/src/controller/timeline/event_timeline.dart';
import 'package:fiber_provider_devtools/src/controller/timeline/timeline_filter.dart';
import 'package:fiber_provider_devtools/src/controller/timeline/timeline_kind.dart';
import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';
import 'package:fiber_provider_devtools/src/model/overlay/overlay_status.dart';
import 'package:fiber_provider_devtools/src/model/stats/consumer_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/notifier_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:fiber_provider_devtools/src/protocol/provider_extension.dart';
import 'package:fiber_provider_devtools/src/service/provider_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// The state of the extension: the timeline and its filters, the last stats,
/// the overlay and the debug switches.
///
/// Every view reads it and calls it, never the app directly, so the views
/// behave the same with a real app, a recorded session or a test. It keeps
/// the stats fresh while [isAutoRefreshing] and after each reconnection. A
/// failed request keeps the previous data and sets [error], which the next
/// success clears.
///
/// ```dart
/// final controller = ProviderController(service);
/// controller.query = 'cart';
/// controller.visibleEvents; // the matching events, newest first
/// ```
final class ProviderController extends ChangeNotifier {
  /// The connection to the app.
  final ProviderService service;
  late final StreamSubscription<ProviderEvent> _subscription;
  final EventTimeline _timeline;
  final TimelineFilter _filter = TimelineFilter();
  Timer? _poll;
  bool _isRefreshing = false;
  bool _isDisposed = false;
  StatsSnapshot? _stats;
  OverlayStatus? _overlay;
  bool? _explainRebuilds;
  String? _error;
  bool _isAutoRefreshing = true;
  bool _showsDisposedBuilders = false;
  List<ProviderEvent>? _visibleEvents;
  List<ConsumerInfo>? _buildersByBuilds;
  List<NotifierInfo>? _notifiersByUselessNotifies;
  GraphLayout? _graphLayout;
  int? _eventsFrameCallbackId;

  /// A controller driven by [service], refreshing the stats every
  /// [pollInterval], or only on demand when [pollInterval] is `null`, and
  /// keeping at most [maxEvents] events in the timeline.
  ProviderController({
    required this.service,
    Duration? pollInterval = const Duration(seconds: 1),
    int maxEvents = 5000,
  }) : _timeline = EventTimeline(maxEvents) {
    _subscription = service.events.listen(_onEvent);
    service.connected.addListener(_onConnectionChanged);
    if (pollInterval != null) {
      _poll = Timer.periodic(pollInterval, (_) => _onPoll());
    }
    if (service.connected.value) {
      unawaited(refreshAll());
    }
  }

  /// How many events the timeline keeps; older ones are dropped first.
  int get maxEvents => _timeline.maxEvents;

  /// All the recorded events, oldest first.
  List<ProviderEvent> get events => _timeline.events;

  /// The last answer of `ext.provider.stats`, or `null` before the
  /// first one.
  StatsSnapshot? get stats => _stats;

  /// The last answer of `ext.provider.overlay`, or `null` before the
  /// first one.
  OverlayStatus? get overlay => _overlay;

  /// The value of `ProviderDebug.explainRebuilds`, or `null` when
  /// unknown or not available on the app.
  bool? get explainRebuilds => _explainRebuilds;

  /// Why the last request failed, or `null` after a success.
  String? get error => _error;

  /// Whether an app is connected.
  bool get isConnected => service.connected.value;

  /// Whether the stats are refreshed every poll interval.
  bool get isAutoRefreshing => _isAutoRefreshing;
  set isAutoRefreshing(bool value) => _update(() => _isAutoRefreshing = value);

  /// Whether the timeline is paused.
  ///
  /// While paused, incoming events are dropped and counted in
  /// [droppedEvents].
  bool get isPaused => _timeline.isPaused;

  /// How many events were dropped since the pause began.
  int get droppedEvents => _timeline.droppedEvents;

  /// The text the visible events must contain, ignoring case: in the label,
  /// the message, the origin, the reason or the notifier.
  String get query => _filter.query;
  set query(String value) => _updateTimeline(() => _filter.query = value);

  /// The id of the only notifier (`NotifierInfo.id`) whose events are
  /// visible, or `null` for all of them.
  NotifierId? get notifierFilter => _filter.notifierId;
  set notifierFilter(NotifierId? value) =>
      _updateTimeline(() => _filter.notifierId = value);

  /// Which kinds of events are visible.
  TimelineKind get kind => _filter.kind;
  set kind(TimelineKind value) => _updateTimeline(() => _filter.kind = value);

  /// Whether the first build of each builder is visible, `true` by default.
  bool get showsFirstBuilds => _filter.showsFirstBuilds;
  set showsFirstBuilds(bool value) =>
      _updateTimeline(() => _filter.showsFirstBuilds = value);

  /// Whether the graph also shows the builders that left the widget tree.
  bool get showsDisposedBuilders => _showsDisposedBuilders;
  set showsDisposedBuilders(bool value) => _update(() {
    _showsDisposedBuilders = value;
    _graphLayout = null;
  });

  /// The events matching the filters, newest first.
  ///
  /// Like the other lists below, it is cheap to read at every build.
  List<ProviderEvent> get visibleEvents => _visibleEvents ??= _filter.apply(
    events: _timeline.newestFirst,
    resolver: _resolver,
  );

  /// The builders of the last [stats], the most built first, or an empty
  /// list before any stats.
  List<ConsumerInfo> get buildersByBuilds =>
      _buildersByBuilds ??= List.unmodifiable(
        <ConsumerInfo>[...?_stats?.consumers]
          ..sort((a, b) => b.builds - a.builds),
      );

  /// The notifiers of the last [stats], the most uselessly notified first,
  /// or an empty list before any stats.
  List<NotifierInfo> get notifiersByUselessNotifies =>
      _notifiersByUselessNotifies ??= List.unmodifiable(
        <NotifierInfo>[...?_stats?.notifiers]
          ..sort((a, b) => b.uselessNotifies - a.uselessNotifies),
      );

  /// The graph of the last [stats], with the disposed builders when
  /// [showsDisposedBuilders], or `null` before any stats.
  GraphLayout? get graphLayout => switch (_stats) {
    null => null,
    final stats => _graphLayout ??= computeGraphLayout(
      stats: stats,
      includeDisposed: _showsDisposedBuilders,
    ),
  };

  /// Finds the notifier of an event through the last [stats].
  EventNotifierResolver get _resolver => EventNotifierResolver(_stats);

  /// The id of the notifier of [event], or `null` when unknown.
  ///
  /// Newer runtimes send it in the event. For a rebuild event from an older
  /// runtime, it is found through the builder in the last [stats].
  NotifierId? notifierIdOf(ProviderEvent event) =>
      _resolver.notifierIdOf(event);

  /// Pauses the timeline, or resumes it and forgets the dropped events.
  void togglePause() => _updateTimeline(_timeline.togglePause);

  /// Clears the timeline, not the stats of the app (see [resetStats]).
  void clearTimeline() => _updateTimeline(_timeline.clear);

  /// Fetches the stats.
  ///
  /// Notifies only when the stats or [error] changed.
  Future<void> refreshStats() => _whileRefreshing(_fetchStats);

  /// Fetches the stats, then the overlay and `explainRebuilds`, which
  /// only change through the controls or a new app.
  Future<void> refreshAll() => _whileRefreshing(() async {
    await _fetchStats();
    await _fetchDebugSwitches();
  });

  /// Clears the counters of the app with `ext.provider.reset` and the
  /// timeline, then refreshes the stats.
  Future<void> resetStats() async {
    await _attemptThenNotify(service.resetStats);
    clearTimeline();
    await refreshStats();
  }

  /// Turns the tracking of the app on when [isEnabled], off otherwise, then
  /// refreshes everything.
  Future<void> setTracking(bool isEnabled) async {
    await _attemptThenNotify(() => service.setTracking(isEnabled));
    await refreshAll();
  }

  /// Shows the on-device rebuild overlay when [isShown], hides it otherwise,
  /// then refreshes the stats, since showing it turns the tracking on.
  Future<void> setOverlay(bool isShown) async {
    if (await _attemptThenNotify(() => service.setOverlay(isShown))
        case final overlay?) {
      _overlay = overlay;
    }
    await refreshStats();
  }

  /// Writes [isEnabled] into `ProviderDebug.explainRebuilds`, then refreshes
  /// the stats, since turning it on turns the tracking on.
  ///
  /// Sets [error] when the app cannot do it.
  Future<void> setExplainRebuilds(bool isEnabled) async {
    final result = await service.setExplainRebuilds(isEnabled);
    await refreshStats();
    _explainRebuilds = result;
    if (result == null) {
      _error =
          'explainRebuilds is not available on this app (no '
          '${ProviderExtension.explainRebuilds.method} service '
          'extension, and the expression evaluation failed).';
    }
    notifyListeners();
  }

  /// Notifies unless disposed, since requests still in flight complete
  /// after [dispose].
  @override
  void notifyListeners() {
    _cancelEventsNotification();
    if (!_isDisposed) {
      super.notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _cancelEventsNotification();
    _poll?.cancel();
    unawaited(_subscription.cancel());
    service.connected.removeListener(_onConnectionChanged);
    super.dispose();
  }

  /// Runs [refresh], during which the poll skips its turn.
  Future<void> _whileRefreshing(Future<void> Function() refresh) async {
    _isRefreshing = true;
    try {
      await refresh();
    } finally {
      _isRefreshing = false;
    }
  }

  Future<void> _fetchStats() async {
    final previousError = _error;
    final stats = await _attempt(service.fetchStats);
    if (stats != null && stats != _stats) {
      _stats = stats;
      _forgetDerivedState();
      notifyListeners();
    } else if (_error != previousError) {
      notifyListeners();
    }
  }

  /// Fetches the state of the two debug switches: the on-device overlay
  /// and `explainRebuilds`.
  Future<void> _fetchDebugSwitches() async {
    if (await _attemptThenNotify(service.fetchOverlay) case final overlay?) {
      _overlay = overlay;
    }
    _explainRebuilds = await service.fetchExplainRebuilds();
    notifyListeners();
  }

  void _forgetDerivedState() {
    _visibleEvents = null;
    _buildersByBuilds = null;
    _notifiersByUselessNotifies = null;
    _graphLayout = null;
  }

  void _onPoll() {
    if (_isAutoRefreshing && isConnected && !_isRefreshing) {
      unawaited(refreshStats());
    }
  }

  void _onEvent(ProviderEvent event) {
    _timeline.add(event);
    _visibleEvents = null;
    _notifyEventsAtNextFrame();
  }

  /// Notifies the events at the next frame, once however many arrive until
  /// then.
  void _notifyEventsAtNextFrame() {
    if (_eventsFrameCallbackId != null || _isDisposed) return;
    _eventsFrameCallbackId = SchedulerBinding.instance.scheduleFrameCallback((
      _,
    ) {
      _eventsFrameCallbackId = null;
      notifyListeners();
    });
  }

  void _cancelEventsNotification() {
    if (_eventsFrameCallbackId case final id?) {
      SchedulerBinding.instance.cancelFrameCallbackWithId(id);
      _eventsFrameCallbackId = null;
    }
  }

  void _onConnectionChanged() {
    if (isConnected) {
      unawaited(refreshAll());
    } else {
      _error = null;
    }
    notifyListeners();
  }

  void _update(VoidCallback change) {
    change();
    notifyListeners();
  }

  /// Applies [change] to the timeline or its filters, which only the
  /// visible events are computed from, then notifies.
  void _updateTimeline(VoidCallback change) => _update(() {
    change();
    _visibleEvents = null;
  });

  /// The result of [request], or `null` when it throws, then notifies.
  ///
  /// A failure becomes [error] for the banner instead of an uncaught
  /// exception.
  Future<T?> _attemptThenNotify<T>(Future<T> Function() request) async {
    try {
      return await _attempt(request);
    } finally {
      notifyListeners();
    }
  }

  /// The result of [request], or `null` when it throws, recording the
  /// failure in [error] without notifying.
  Future<T?> _attempt<T>(Future<T> Function() request) async {
    try {
      final result = await request();
      _error = null;
      return result;
    } on Object catch (requestError) {
      _error = '$requestError';
      return null;
    }
  }
}
