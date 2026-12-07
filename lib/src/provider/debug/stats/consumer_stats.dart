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
import 'package:fiber_app/src/provider/debug/stats/debug_consumer_id.dart';
import 'package:fiber_app/src/provider/debug/stats/debug_notifier_id.dart';
import 'package:flutter/foundation.dart';

/// The debug stats of one tracked `ProviderBuilder`: how often it built,
/// why, and whether its `select` really filters.
///
/// Use it to find the builder that rebuilds too much. Read it from
/// `ProviderDebug.stats`, or print the advice of every builder:
///
/// ```dart
/// for (final consumer in ProviderDebug.stats.consumers) {
///   debugPrint('${consumer.label}: ${consumer.builds} builds');
///   consumer.hints.forEach(debugPrint);
/// }
/// ```
@immutable
final class ConsumerStats {
  /// The number of evaluations [hints] needs to judge a select.
  static const minEvaluationsForHint = 20;

  /// The share of evaluations above which a select that changed almost never
  /// filters.
  static const inefficientSelectRatio = 0.95;

  /// The number given to the builder by the tracking, from 1.
  final DebugConsumerId id;

  /// The `debugLabel` if given, otherwise the widget type and the line
  /// that created it, when known.
  final String label;

  /// The widget type, for example `ProviderBuilder<ProviderMyView>`.
  final String widgetType;

  /// Where the widget was created, as `file.dart:line:column`, if known.
  final String? location;

  /// The `NotifierStats.id` of the notifier it listens to.
  final DebugNotifierId? notifierId;

  /// Whether the last build used `select`.
  final bool hasSelect;

  /// Whether the builder is still in the tree.
  final bool mounted;

  /// The number of times `builder` was called.
  final int builds;

  /// The times a notify left the value of `select` equal, so the builder
  /// did not run. Several notifies in the same frame count once.
  final int skippedNotifies;

  /// The number of builds per reason since the last reset.
  final Map<RebuildReason, int> rebuildReasons;

  /// The explanation of the last build.
  final RebuildExplanation? lastRebuild;

  /// The rebuilds caused by a change of the selected value
  /// ([RebuildReason.selectChanged]).
  final int selectChanges;

  /// Among [selectChanges], those where the value printed the same before
  /// and after: an object without `==`, or a new instance each time.
  final int sameTextChanges;

  /// Among [selectChanges], those caused by a selected record.
  final int recordChanges;

  /// The last change counted in [sameTextChanges].
  final String? lastSameTextChange;

  /// The stats of the builder number [id].
  const ConsumerStats({
    required this.id,
    required this.label,
    required this.widgetType,
    required this.location,
    required this.notifierId,
    required this.hasSelect,
    required this.mounted,
    required this.builds,
    required this.skippedNotifies,
    this.rebuildReasons = const {},
    this.lastRebuild,
    this.selectChanges = 0,
    this.sameTextChanges = 0,
    this.recordChanges = 0,
    this.lastSameTextChange,
  });

  /// The evaluations of `select` after notifies: [skippedNotifies] +
  /// [selectChanges].
  int get selectEvaluations => skippedNotifies + selectChanges;

  /// Advice about the select of this builder, when:
  ///
  /// - it almost never filters: it changed on more than 95% of at least 20
  ///   evaluations;
  /// - it always changes while printing the same value: an object without
  ///   `==`, or a new instance each time;
  /// - it returns a record, which is never equal.
  List<String> get hints => [?_valueHint, ?_filterHint];

  String? get _valueHint {
    if (recordChanges > 0) {
      return 'select returns a record, which is never equal: builder runs on '
          'every notify. Return a list instead: (p) => [a, b].';
    }
    if (selectChanges >= 3 && sameTextChanges == selectChanges) {
      return 'select changed $selectChanges times while printing the same '
          'value (${lastSameTextChange ?? '?'}): it likely returns an object '
          'without == (or a new instance on each call). Select its fields '
          'instead.';
    }
    return null;
  }

  String? get _filterHint {
    final evaluations = selectEvaluations;
    if (!hasSelect ||
        evaluations < minEvaluationsForHint ||
        selectChanges <= evaluations * inefficientSelectRatio) {
      return null;
    }
    return 'select almost never filters: it changed on $selectChanges of '
        '$evaluations evaluations. Select only what builder shows, or drop '
        'select (it costs a copy and a comparison per notify for nothing).';
  }

  /// These stats as a JSON-compatible map, for DevTools.
  Map<String, Object?> toJson() => {
    'id': id,
    'label': label,
    'widgetType': widgetType,
    'location': location,
    'notifierId': notifierId,
    'hasSelect': hasSelect,
    'mounted': mounted,
    'builds': builds,
    'skippedNotifies': skippedNotifies,
    'rebuildReasons': {
      for (final entry in rebuildReasons.entries) entry.key.name: entry.value,
    },
    'lastRebuild': lastRebuild?.toJson(),
    'selectEvaluations': selectEvaluations,
    'selectChanges': selectChanges,
    'sameTextChanges': sameTextChanges,
    'recordChanges': recordChanges,
    'hints': hints,
  };
}
