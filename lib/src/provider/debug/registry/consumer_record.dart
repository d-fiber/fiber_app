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

import 'package:fiber_app/src/provider/debug/explain/rebuild_explanation.dart';
import 'package:fiber_app/src/provider/debug/explain/rebuild_reason.dart';
import 'package:fiber_app/src/provider/debug/overlay/debug_overlay_target.dart';
import 'package:fiber_app/src/provider/debug/overlay/overlay_events.dart';
import 'package:fiber_app/src/provider/debug/overlay/rebuild_overlay_kind.dart';
import 'package:fiber_app/src/provider/debug/registry/notifier_record.dart';
import 'package:fiber_app/src/provider/debug/registry/tracked_consumer.dart';
import 'package:fiber_app/src/provider/debug/stats/consumer_stats.dart';
import 'package:fiber_app/src/provider/debug/stats/debug_consumer_id.dart';
import 'package:fiber_app/src/provider/debug/stats/debug_notifier_id.dart';
import 'package:fiber_app/src/provider/debug/trace/creation_location.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// What the tracking knows of one `ProviderBuilder`.
@internal
final class ConsumerRecord
    with OverlayEvents
    implements DebugOverlayTarget, TrackedConsumer {
  @override
  final DebugConsumerId id;

  /// The runtime type of the widget.
  final String widgetType;

  /// Where the widget was created, see [debugCreationLocation].
  final String? location;
  @override
  State? state;

  /// The notifier it listens to, `null` while it is not tracked.
  NotifierRecord? notifier;

  /// The `debugLabel` of its last build.
  String? debugLabel;
  @override
  bool hasSelect = false;

  /// See [ConsumerStats.builds].
  int builds = 0;

  /// See [ConsumerStats.skippedNotifies].
  int skippedNotifies = 0;
  @override
  int lastBuild = 0;

  /// The widget of its last tracked build, for the rebuild explanations.
  Widget? lastWidget;

  /// The `child` of the widget of its last tracked build, for the rebuild
  /// explanations.
  Widget? lastChild;

  /// The id of the notifier of its last tracked build.
  DebugNotifierId? lastNotifierId;

  /// [NotifierRecord.totalNotifies] when it last read the state.
  int notifiesSeen = 0;

  /// Whether it was shown again since its last build.
  bool isShown = false;
  @override
  RebuildExplanation? lastRebuild;

  /// See [ConsumerStats.rebuildReasons].
  final Map<RebuildReason, int> reasons = {};

  /// See [ConsumerStats.selectChanges].
  int selectChanges = 0;

  /// See [ConsumerStats.sameTextChanges].
  int sameTextChanges = 0;

  /// See [ConsumerStats.recordChanges].
  int recordChanges = 0;

  /// See [ConsumerStats.lastSameTextChange].
  String? lastSameTextChange;
  @override
  bool isCheckingOnBuild = false;

  /// The record number [id] of [state].
  ConsumerRecord({required this.id, required State this.state})
    : widgetType = state.widget.runtimeType.toString(),
      location = debugCreationLocation(state.widget);

  @override
  bool get isDirty {
    final state = this.state;
    return state != null &&
        state.mounted &&
        switch (state.context) {
          Element(:final dirty) => dirty,
          _ => false,
        };
  }

  @override
  bool get willRebuild => isDirty && !isCheckingOnBuild;

  @override
  String get label =>
      debugLabel ?? (location == null ? widgetType : '$widgetType @ $location');

  @override
  RebuildOverlayKind get kind => RebuildOverlayKind.builder;

  @override
  String get badgeText => '$count';

  @override
  Color get color => (lastRebuild?.reason ?? RebuildReason.firstBuild).color;

  @override
  int get count => builds;

  /// Listens to [record] instead of its current notifier.
  void listenTo(NotifierRecord record) {
    notifier?.detach(this);
    notifier = record;
    record.attach(this);
  }

  /// Stops listening to its notifier.
  void stopListening() {
    notifier?.detach(this);
    notifier = null;
  }

  /// Its stats as of now.
  ConsumerStats snapshot() => ConsumerStats(
    id: id,
    label: label,
    widgetType: widgetType,
    location: location,
    notifierId: notifier?.id,
    hasSelect: hasSelect,
    mounted: state != null,
    builds: builds,
    skippedNotifies: skippedNotifies,
    rebuildReasons: Map.unmodifiable(reasons),
    lastRebuild: lastRebuild,
    selectChanges: selectChanges,
    sameTextChanges: sameTextChanges,
    recordChanges: recordChanges,
    lastSameTextChange: lastSameTextChange,
  );

  /// Sets its counters back to zero and forgets its last rebuild.
  void resetCounts() {
    builds = 0;
    skippedNotifies = 0;
    reasons.clear();
    selectChanges = 0;
    sameTextChanges = 0;
    recordChanges = 0;
    lastSameTextChange = null;
    lastRebuild = null;
    resetEvents();
  }
}
