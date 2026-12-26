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

import 'package:fiber_app/src/state/debug/provider_debug.dart' show ProviderDebug;
import 'package:fiber_app/src/state/debug/registry/rebuild_listener.dart';
import 'package:fiber_app/src/state/debug/stats/debug_consumer_id.dart' show DebugConsumerId;
import 'package:fiber_app/src/state/debug/stats/rebuild_explanation.dart' show RebuildExplanation;
import 'package:fiber_app/src/testing/performance/budget/budget_report.dart';
import 'package:fiber_app/src/testing/performance/budget/frame_counter.dart';
import 'package:fiber_app/src/testing/performance/budget/widget_build_counter.dart';
import 'package:fiber_app/src/testing/performance/stats/tracking_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

/// Counts what an action costs between [start] and [stop]: the builds of
/// `ProviderBuilder`s with their reasons, the `select` evaluations, the
/// notifies, the frames and the builds of all widgets.
@internal
final class BudgetMeter {
  /// The key of a build in [counts] and [BudgetReport.buildsByLabel].
  final String Function(RebuildExplanation explanation)? label;

  /// Every build of a `ProviderBuilder`, in order.
  final List<RebuildExplanation> explanations = [];

  /// The builds per key (see [label]).
  final Map<String, int> counts = {};

  /// The reason of the first build of each key.
  final Map<String, String> examples = {};
  final Map<DebugConsumerId, int> _buildsByBuilder = {};
  final TrackingSession _tracking = TrackingSession();
  final WidgetBuildCounter _widgetBuilds = WidgetBuildCounter();
  VoidCallback? _removeRebuildListener;
  int _selectEvaluationsBefore = 0;
  int _notifiesBefore = 0;
  int _framesBefore = 0;
  int _selectEvaluations = 0;
  int _notifies = 0;
  int _frames = 0;

  /// A meter keying the builds with [label], or with the label of the
  /// builder when it is `null`.
  BudgetMeter([this.label]);

  /// Runs [action] between the [start] and the [stop] of a new meter keying
  /// the builds with [label], and returns the meter with what it counted.
  static Future<BudgetMeter> record({
    required Future<void> Function() action,
    String Function(RebuildExplanation explanation)? label,
  }) async {
    final meter = BudgetMeter(label)..start();
    try {
      await action();
    } finally {
      meter.stop();
    }
    return meter;
  }

  /// The builds of `ProviderBuilder`s counted so far.
  int get builds => explanations.length;

  /// The distinct `ProviderBuilder`s that built.
  int get builders => _buildsByBuilder.length;

  /// Starts counting. Fails the test outside of debug mode, where rebuilds
  /// are not counted.
  void start() {
    if (!kDebugMode) {
      fail('provider rebuild tracking only works in debug mode.');
    }
    _tracking.start();
    _removeRebuildListener = debugAddRebuildListener(_add);
    _selectEvaluationsBefore = _totalSelectEvaluations();
    _notifiesBefore = _totalNotifies();
    ensureFrameCounter();
    _framesBefore = frameCount;
    _widgetBuilds.start();
  }

  /// Stops counting.
  void stop() {
    _removeRebuildListener?.call();
    _removeRebuildListener = null;
    _widgetBuilds.stop();
    _frames = frameCount - _framesBefore;
    _selectEvaluations = _totalSelectEvaluations() - _selectEvaluationsBefore;
    _notifies = _totalNotifies() - _notifiesBefore;
    _tracking.stop();
  }

  /// The cost counted between [start] and [stop].
  BudgetReport report() => BudgetReport(
    builds: builds,
    selectEvaluations: _selectEvaluations,
    frames: _frames,
    widgetBuilds: _widgetBuilds.builds,
    notifies: _notifies,
    buildsByLabel: Map.unmodifiable(counts),
  );

  /// The builds, one line per builder label and reason, each starting with
  /// [indent]; `none` when nothing built.
  String describeBuilds(String indent) {
    if (explanations.isEmpty) return '${indent}none\n';
    final reasonsByLabel = <String, Map<String, int>>{};
    for (final explanation in explanations) {
      final reasons = reasonsByLabel.putIfAbsent(explanation.label, () => {});
      reasons[explanation.message] = (reasons[explanation.message] ?? 0) + 1;
    }
    final buffer = StringBuffer();
    reasonsByLabel.forEach(
      (label, reasons) => reasons.forEach((message, count) {
        buffer.writeln('$indent$label x$count: $message');
      }),
    );
    return buffer.toString();
  }

  void _add(RebuildExplanation explanation) {
    final key = switch (label) {
      final label? => label(explanation),
      null => explanation.label,
    };
    explanations.add(explanation);
    _buildsByBuilder.update(explanation.consumerId, (builds) => builds + 1, ifAbsent: () => 1);
    counts[key] = (counts[key] ?? 0) + 1;
    examples.putIfAbsent(key, () => explanation.message);
  }
}

int _totalSelectEvaluations() =>
    ProviderDebug.stats.consumers.fold(0, (sum, consumer) => sum + consumer.selectEvaluations);

int _totalNotifies() => ProviderDebug.stats.notifiers.fold(0, (sum, notifier) => sum + notifier.notifies);
