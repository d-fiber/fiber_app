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

import 'package:fiber_app/src/state/debug/records/providers/consumer_record.dart';
import 'package:fiber_app/src/state/debug/records/providers/notifier_record.dart';
import 'package:fiber_app/src/state/debug/records/widgets/debug_build.dart';
import 'package:fiber_app/src/state/debug/stats/rebuild_explanation.dart';
import 'package:fiber_app/src/state/debug/stats/rebuild_reason.dart';
import 'package:fiber_app/src/state/select/snapshot/snapshot.dart';
import 'package:fiber_app/src/state/select/snapshot/snapshot_diff.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Why [build] of the builder [record], which reads [notifier], happens.
///
/// Called right before the builder runs, with the [record] of its previous
/// tracked build. It also counts the select changes of [record] (see
/// [ConsumerRecord.selectChanges]).
@internal
RebuildExplanation explainRebuild({
  required ConsumerRecord record,
  required NotifierRecord notifier,
  required DebugBuild build,
}) {
  // A builder whose previous builds were not tracked counts the notifies
  // seen since the tracking was enabled.
  final lastNotifierId = record.lastNotifierId;
  final notifies = lastNotifierId == null || lastNotifierId == notifier.id
      ? notifier.totalNotifies - record.notifiesSeen
      : 0;
  final lastNotify = notifier.lastNotify;
  final origin = notifies > 0 && lastNotify != null ? lastNotify.origin : null;
  final why = _reasonOf(record: record, notifier: notifier, build: build);
  final reason = why.reason;
  final changes = why.changes;
  if (reason == RebuildReason.selectChanged && changes != null) {
    _countSelectChange(record: record, changes: changes);
  }
  final isOriginKept =
      reason == RebuildReason.selectChanged || reason == RebuildReason.noSelect || reason == RebuildReason.shownAgain;
  return RebuildExplanation(
    consumerId: record.id,
    label: build.debugLabel ?? record.label,
    reason: reason,
    changes: changes?.changes ?? const [],
    totalChanges: changes?.total ?? 0,
    origin: isOriginKept ? origin : null,
    notifies: isOriginKept ? notifies : 0,
    detail: why.childNote,
    notifierId: notifier.id,
    timestamp: DateTime.now().microsecondsSinceEpoch,
  );
}

/// Why a builder rebuilds, before it becomes a [RebuildExplanation].
@immutable
final class _Reason {
  /// Why the builder runs.
  final RebuildReason reason;

  /// The changes of the selected value, `null` when none is known.
  final DebugSnapshotDiff? changes;

  /// A note on the child of the builder, `null` when there is none.
  final String? childNote;

  /// The [reason] of a rebuild, with its select [changes] and [childNote].
  const _Reason({required this.reason, this.changes, this.childNote});
}

_Reason _reasonOf({required ConsumerRecord record, required NotifierRecord notifier, required DebugBuild build}) {
  DebugSnapshotDiff? diff() => build.isSelecting && !debugSnapshotsEqual(a: build.previousSnapshot, b: build.snapshot)
      ? debugSnapshotDiff(before: build.previousSnapshot, after: build.snapshot)
      : null;

  final widget = build.state.widget;
  final lastNotifierId = record.lastNotifierId;
  final lastWidget = record.lastWidget;
  if (build.isFirstBuild ?? lastWidget == null) {
    return const _Reason(reason: RebuildReason.firstBuild);
  }
  if (lastNotifierId != null && lastNotifierId != notifier.id) {
    return const _Reason(reason: RebuildReason.notifierChanged);
  }
  if (lastWidget != null && !identical(lastWidget, widget)) {
    return _Reason(
      reason: RebuildReason.parentRebuilt,
      // Only when the previous build selected too.
      changes: record.isSelecting ? diff() : null,
      childNote: _childNote(before: record.lastChild, after: build.child),
    );
  }
  if (record.isShown) {
    return _Reason(reason: RebuildReason.shownAgain, changes: diff());
  }
  if (build.isSelecting) {
    if (diff() case final changes?) {
      return _Reason(reason: RebuildReason.selectChanged, changes: changes);
    }
  }
  // Same notifier as the last build here: the notifies since are its own.
  final notifies = notifier.totalNotifies - record.notifiesSeen;
  if (!build.isSelecting && notifies > 0) {
    return const _Reason(reason: RebuildReason.noSelect);
  }
  return const _Reason(reason: RebuildReason.other);
}

void _countSelectChange({required ConsumerRecord record, required DebugSnapshotDiff changes}) {
  record.selectChanges++;
  if (changes.isSameText) {
    record
      ..sameTextChanges += 1
      ..lastSameTextChange = changes.changes.first;
  }
  if (changes.isRecording) {
    record.recordChanges++;
  }
}

/// For a `ProviderBuilder.child` rebuilt by its parent: whether the child
/// subtree rebuilds too.
String? _childNote({required Widget? before, required Widget? after}) {
  if (after == null) return null;
  return identical(before, after)
      ? 'same child: only the builder part rebuilt'
      : 'new child: the child subtree rebuilds too';
}
