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

import 'package:fiber_app/src/state/debug/records/overlay/debug_overlay_changes.dart';
import 'package:fiber_app/src/state/debug/records/overlay/debug_overlay_target.dart';
import 'package:fiber_app/src/state/debug/records/overlay/rebuild_overlay_kind.dart';
import 'package:fiber_app/src/state/debug/records/providers/consumer_record.dart';
import 'package:fiber_app/src/state/debug/records/providers/notifier_record.dart';
import 'package:fiber_app/src/state/debug/records/providers/pending_notify.dart';
import 'package:fiber_app/src/state/debug/records/widgets/debug_build.dart';
import 'package:fiber_app/src/state/debug/records/widgets/render_record.dart';
import 'package:fiber_app/src/state/debug/registry/rebuild_explainer.dart';
import 'package:fiber_app/src/state/debug/registry/rebuild_log.dart';
import 'package:fiber_app/src/state/debug/registry/useless_notify_judge.dart';
import 'package:fiber_app/src/state/debug/stats/debug_consumer_id.dart';
import 'package:fiber_app/src/state/debug/stats/debug_notifier_id.dart';
import 'package:fiber_app/src/state/debug/stats/provider_stats.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The single registry of the debug tooling.
@internal
final DebugRegistry debugRegistry = DebugRegistry();

/// What the debug tooling tracked: the builders, the notifiers, the render
/// widgets, and the rebuild explanations. Used in debug mode only.
@internal
final class DebugRegistry {
  /// The most disposed builders kept for the reports, so that a long session
  /// with tracking on does not grow.
  static const _maxDisposed = 200;

  /// The most notifiers without builders kept for the reports, for the same
  /// reason: each screen opened brings a new notifier.
  static const _maxUnusedNotifiers = 200;

  /// Whether builds and notifies are tracked.
  bool isEnabled = false;

  /// The builders by state.
  final Expando<ConsumerRecord> consumerRecords = Expando<ConsumerRecord>('provider consumer');

  /// The notifiers by notifier.
  final Expando<NotifierRecord> notifierRecords = Expando<NotifierRecord>('provider notifier');

  /// The `ProviderOpacity` and `ProviderPaint` widgets by state.
  final Expando<RenderRecord> renderRecords = Expando<RenderRecord>('provider render');

  /// The tracked `ProviderOpacity` and `ProviderPaint` widgets, in the order
  /// they were seen.
  final List<RenderRecord> renderTargets = [];

  /// The most recent explanations and their listeners.
  final RebuildLog rebuildLog = RebuildLog();

  /// Decides which notifies were useless.
  final UselessNotifyJudge _judge = const UselessNotifyJudge();

  /// The tracked builders, in the order they were seen.
  final List<ConsumerRecord> _consumers = [];

  /// The notifiers listened to by a tracked builder, in the order they
  /// were seen.
  final List<NotifierRecord> _notifiers = [];

  /// A counter that orders the tracked builds, notifies and updates.
  int _sequence = 0;

  /// The id of the last tracked builder.
  int _nextConsumerId = 0;

  /// The id of the last tracked notifier.
  int _nextNotifierId = 0;

  /// The id of the last tracked render widget.
  int _nextRenderId = 0;

  /// The mounted widgets tracked for the rebuild overlay.
  Iterable<DebugOverlayTarget> get mountedTargets sync* {
    for (final consumer in _consumers) {
      if (consumer.state?.mounted ?? false) {
        yield consumer;
      }
    }
    for (final record in renderTargets) {
      if (record.state?.mounted ?? false) {
        yield record;
      }
    }
  }

  /// The record of a `ProviderOpacity` or `ProviderPaint` [state], created if
  /// needed with [kind].
  RenderRecord renderRecord({required State state, required RebuildOverlayKind kind}) {
    if (renderRecords[state] case final record?) return record;
    final record = RenderRecord(id: ++_nextRenderId, state: state, kind: kind);
    renderRecords[state] = record;
    renderTargets.add(record);
    return record;
  }

  /// The record of [notifier], created if needed.
  NotifierRecord notifierRecord(ChangeNotifier notifier) {
    if (notifierRecords[notifier] case final record?) return record;
    final record = NotifierRecord(
      id: DebugNotifierId(++_nextNotifierId),
      type: objectRuntimeType(notifier, 'ChangeNotifier'),
    );
    notifierRecords[notifier] = record;
    return record;
  }

  /// Tracks a `ProviderBuilder` [state] built before the tracking was
  /// enabled, with its [debugLabel] and [child]: its next build is
  /// explained as a rebuild.
  void adoptConsumer({required State state, String? debugLabel, Widget? child}) {
    if (consumerRecords[state] != null) return;
    _addConsumer(state)
      ..debugLabel = debugLabel
      ..lastWidget = state.widget
      ..lastChild = child;
  }

  /// Records a build of a `ProviderBuilder`, explains it, and publishes the
  /// explanation.
  void onBuild(DebugBuild build) {
    final state = build.state;
    final record = consumerRecords[state] ?? _addConsumer(state);
    final notifier = notifierRecord(build.notifier);
    final explanation = explainRebuild(record: record, notifier: notifier, build: build);
    record
      ..debugLabel = build.debugLabel
      ..isSelecting = build.isSelecting
      ..builds += 1
      ..lastBuild = ++_sequence
      ..lastWidget = state.widget
      ..lastChild = build.child
      ..lastNotifierId = notifier.id
      ..notifiesSeen = notifier.totalNotifies
      ..isShown = false
      ..lastRebuild = explanation;
    _judge.settleCheckOnBuild(record);
    record.reasons[explanation.reason] = (record.reasons[explanation.reason] ?? 0) + 1;
    record.onEvent();
    if (!notifier.isListed) {
      notifier.isListed = true;
      _notifiers.add(notifier);
    }
    if (!identical(record.notifier, notifier)) {
      record.listenTo(notifier);
    }
    rebuildLog.publish(explanation);
    debugOverlayChanges.changed();
  }

  /// Records that [record] evaluated its select after notifies and found the
  /// same value.
  void onSkip(ConsumerRecord record) {
    record
      ..skippedNotifies += 1
      ..isShown = false;
    _judge.settleCheckOnBuild(record);
    final notifier = record.notifier;
    if (notifier != null && notifier.id == record.lastNotifierId) {
      record.notifiesSeen = notifier.totalNotifies;
    }
  }

  /// Records a notify of [record].
  ///
  /// [isCounted] tells whether the notify is counted in the stats, because a
  /// tracked builder listens to [record]; otherwise it is only remembered
  /// for the rebuild explanations.
  void onNotify({required NotifierRecord record, bool isCounted = true}) {
    final notify = PendingNotify(sequence: ++_sequence, stack: StackTrace.current);
    record
      ..totalNotifies += 1
      ..lastNotify = notify;
    if (!isCounted) return;
    record.notifies += 1;
    record.pending.add(notify);
  }

  /// Records that a `ProviderOpacity` or `ProviderPaint` of [notifier]
  /// applied a new value: the pending notifies of [notifier] were useful.
  void onRenderUpdate(ChangeNotifier notifier) {
    notifierRecords[notifier]?.lastRenderUpdate = ++_sequence;
  }

  /// Forgets the `ProviderBuilder` [state], disposed, and judges the notifies
  /// that waited for its check on build.
  void onDispose(State state) {
    final record = consumerRecords[state];
    if (record == null) return;
    final notifier = record.notifier;
    record
      ..state = null
      ..lastWidget = null
      ..lastChild = null
      ..stopListening();
    debugOverlayChanges.changed();
    if (record.isCheckingOnBuild) {
      record.isCheckingOnBuild = false;
      if (notifier != null && notifier.awaiting.isNotEmpty) {
        _judge.judgeAwaiting(notifier: notifier);
      }
    }
    _pruneDisposed();
    _pruneUnusedNotifiers();
  }

  /// Judges the pending notifies of [notifier] once its builders were
  /// evaluated, when each one that changed is dirty.
  ///
  /// With [isDeferred], some builders are hidden and evaluate when shown:
  /// the notifies are dropped without judging them.
  void resolve({required NotifierRecord notifier, bool isDeferred = false}) =>
      _judge.resolve(notifier: notifier, isDeferred: isDeferred);

  /// Stops tracking, after judging the notifies not evaluated yet. The stats
  /// are kept.
  void disable() {
    _judge.resolveAll(_notifiers);
    isEnabled = false;
    for (final notifier in _notifiers) {
      notifier.stopListening();
    }
    for (final consumer in _consumers) {
      consumer.notifier = null;
    }
  }

  /// Resets the counters, after judging the notifies not evaluated yet. The
  /// builders and notifiers still in use stay tracked.
  void reset() {
    _judge.resolveAll(_notifiers);
    rebuildLog.clear();
    _resetConsumers();
    _resetRenderTargets();
    _resetNotifiers();
  }

  /// The stats as of now.
  ProviderStats snapshot() {
    return ProviderStats(
      isEnabled: isEnabled,
      consumers: [for (final consumer in _consumers) consumer.snapshot()],
      notifiers: [for (final notifier in _notifiers) notifier.snapshot()],
    );
  }

  /// Tracks the `ProviderBuilder` [state] and returns its new record.
  ConsumerRecord _addConsumer(State state) {
    final record = ConsumerRecord(id: DebugConsumerId(++_nextConsumerId), state: state);
    consumerRecords[state] = record;
    _consumers.add(record);
    return record;
  }

  /// Forgets the oldest disposed builders beyond [_maxDisposed].
  void _pruneDisposed() =>
      _pruneOldest(records: _consumers, max: _maxDisposed, isPrunable: (consumer) => consumer.state == null);

  /// Forgets the oldest notifiers beyond [_maxUnusedNotifiers] that no
  /// builder follows and that have no notify left to judge.
  void _pruneUnusedNotifiers() => _pruneOldest(
    records: _notifiers,
    max: _maxUnusedNotifiers,
    isPrunable: (notifier) => notifier.consumers.isEmpty && notifier.pending.isEmpty && notifier.awaiting.isEmpty,
    onPruned: (notifier) => notifier.unlist(),
  );

  /// Removes from [records] the oldest ones [isPrunable] accepts, so that
  /// at most [max] of them are left, calling [onPruned] on each one
  /// removed.
  static void _pruneOldest<R>({
    required List<R> records,
    required int max,
    required bool Function(R record) isPrunable,
    void Function(R record)? onPruned,
  }) {
    var extra = records.where(isPrunable).length - max;
    if (extra <= 0) return;
    records.removeWhere((record) {
      if (extra > 0 && isPrunable(record)) {
        extra--;
        onPruned?.call(record);
        return true;
      }
      return false;
    });
  }

  /// Forgets the disposed builders and resets the counters of the others.
  void _resetConsumers() {
    _consumers.removeWhere((consumer) => consumer.state == null);
    for (final consumer in _consumers) {
      consumer.resetCounts();
    }
  }

  /// Forgets the disposed render widgets and resets the counters of the
  /// others.
  void _resetRenderTargets() {
    renderTargets.removeWhere((record) => record.state == null);
    for (final record in renderTargets) {
      record.resetCounts();
    }
  }

  /// Forgets the notifiers no builder listens to and resets the counters of
  /// the others.
  void _resetNotifiers() {
    _notifiers.removeWhere((notifier) {
      final isUnused = notifier.consumers.isEmpty;
      if (isUnused) {
        notifier.unlist();
      }
      return isUnused;
    });
    for (final notifier in _notifiers) {
      notifier.resetCounts();
    }
  }
}
