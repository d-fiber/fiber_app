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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/model/ids/consumer_id.dart';
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_kind.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_name.dart';
import 'package:fiber_provider_devtools/src/model/stats/efficacy.dart';
import 'package:fiber_provider_devtools/src/protocol/json/lenient_json.dart';

/// The stats of one `ProviderBuilder`.
///
/// The builders table shows one row per instance, and the graph one node.
/// Besides the counters of the runtime, it answers the two questions the
/// table asks: how much `select` filters ([filterRate]) and what to make of
/// it ([efficacy]).
///
/// ```dart
/// final tens = stats.consumer(const ConsumerId(3));
/// tens?.filterRate; // 0.92 when 11 of 12 evaluations avoided a rebuild
/// ```
final class ConsumerInfo with Parity {
  /// How many `select` evaluations [efficacy] needs before judging the
  /// filter rate.
  static const minEvaluationsToJudge = 5;

  /// The [filterRate] from which `select` counts as filtering well.
  static const goodFilterRate = 0.5;

  /// How many builds without `select` make a builder count as often
  /// notified.
  static const hotNoSelectBuilds = 10;

  /// The id the runtime gave this builder.
  final ConsumerId id;

  /// The `debugLabel` of the builder, `?` when the runtime sent none.
  final String label;

  /// The type of the widget holding the builder, empty when unknown.
  final String widgetType;

  /// Where the builder is created in the source, or `null` when unknown.
  final String? location;

  /// The id of the notifier the builder listens to, or `null` when unknown.
  final NotifierId? notifierId;

  /// Whether the builder filters the notifies with a `select`.
  final bool isSelecting;

  /// Whether the builder is still in the widget tree.
  final bool isMounted;

  /// How many times the builder was built.
  final int builds;

  /// How many evaluations after a notify returned an equal value, so the
  /// rebuild was skipped.
  final int skippedNotifies;

  /// How many builds each reason caused, keyed by `RebuildReason.name`.
  final Map<RebuildReasonName, int> rebuildReasons;

  /// The explanation of the last build, or `null` before any.
  final RebuildEvent? lastRebuild;

  /// How many times `select` ran after a notify.
  final int selectEvaluations;

  /// How many of the [selectEvaluations] returned a new value.
  final int selectChanges;

  /// Among [selectChanges], those where the value printed the same before
  /// and after: an object without `==`, or a new instance each time.
  final int sameTextChanges;

  /// Among [selectChanges], those caused by a selected record, which is never
  /// equal to the previous one.
  final int recordChanges;

  /// The advice computed by the runtime (`ConsumerStats.hints`).
  final List<String> hints;

  /// The stats of the builder [id] labelled [label].
  const ConsumerInfo({
    required this.id,
    required this.label,
    this.widgetType = '',
    this.location,
    this.notifierId,
    this.isSelecting = false,
    this.isMounted = true,
    this.builds = 0,
    this.skippedNotifies = 0,
    this.rebuildReasons = const {},
    this.lastRebuild,
    this.selectEvaluations = 0,
    this.selectChanges = 0,
    this.sameTextChanges = 0,
    this.recordChanges = 0,
    this.hints = const [],
  });

  /// The stats described by [json].
  factory ConsumerInfo.fromJson(Map<String, Object?> json) {
    final skipped = lenientInt(value: json['skippedNotifies']);
    final selectChanges = lenientInt(value: json['selectChanges']);
    return ConsumerInfo(
      id: ConsumerId(lenientInt(value: json['id'])),
      label: lenientString(json['label']) ?? '?',
      widgetType: lenientString(json['widgetType']) ?? '',
      location: lenientString(json['location']),
      notifierId: NotifierId.parse(json['notifierId']),
      isSelecting: json['hasSelect'] == true,
      isMounted: json['mounted'] != false,
      builds: lenientInt(value: json['builds']),
      skippedNotifies: skipped,
      rebuildReasons: _readReasonCounts(json['rebuildReasons']),
      lastRebuild: switch (json['lastRebuild']) {
        final Map<Object?, Object?> last => RebuildEvent.fromJson(json: last.cast<String, Object?>()),
        _ => null,
      },
      selectEvaluations: lenientInt(value: json['selectEvaluations'], fallback: skipped + selectChanges),
      selectChanges: selectChanges,
      sameTextChanges: lenientInt(value: json['sameTextChanges']),
      recordChanges: lenientInt(value: json['recordChanges']),
      hints: lenientStrings(json['hints']),
    );
  }

  /// The share of the `select` evaluations that avoided a rebuild, from 0 to
  /// 1, or `null` before any evaluation.
  double? get filterRate => selectEvaluations == 0 ? null : skippedNotifies / selectEvaluations;

  /// The verdict shown in the builders table next to the runtime [hints].
  ///
  /// Hints always win. Without `select`, the builder is
  /// [Efficacy.noSelectHot] from [hotNoSelectBuilds] notified builds. With
  /// it, the verdict waits for [minEvaluationsToJudge] evaluations, then
  /// compares [filterRate] to [goodFilterRate].
  Efficacy get efficacy {
    if (hints.isNotEmpty) return Efficacy.warning;
    if (!isSelecting) {
      final notified = rebuildReasons[RebuildReasonName(RebuildReasonKind.noSelect.name)] ?? 0;
      return notified >= hotNoSelectBuilds ? Efficacy.noSelectHot : Efficacy.noSelect;
    }
    final rate = filterRate;
    if (rate == null || selectEvaluations < minEvaluationsToJudge) {
      return Efficacy.unknown;
    }
    return rate >= goodFilterRate ? Efficacy.good : Efficacy.fair;
  }

  @override
  void props(ParityProps props) => props
    ..value(name: 'id', value: id)
    ..value(name: 'label', value: label)
    ..value(name: 'widgetType', value: widgetType)
    ..value(name: 'location', value: location)
    ..value(name: 'notifierId', value: notifierId)
    ..value(name: 'hasSelect', value: isSelecting)
    ..value(name: 'isMounted', value: isMounted)
    ..value(name: 'builds', value: builds)
    ..value(name: 'skippedNotifies', value: skippedNotifies)
    ..value(name: 'rebuildReasons', value: rebuildReasons)
    ..value(name: 'lastRebuild', value: lastRebuild)
    ..value(name: 'selectEvaluations', value: selectEvaluations)
    ..value(name: 'selectChanges', value: selectChanges)
    ..value(name: 'sameTextChanges', value: sameTextChanges)
    ..value(name: 'recordChanges', value: recordChanges)
    ..value(name: 'hints', value: hints);
}

/// The build count of each reason name in [json], or an empty map when
/// [json] is not a map.
Map<RebuildReasonName, int> _readReasonCounts(Object? json) => {
  if (json is Map)
    for (final entry in json.entries) RebuildReasonName('${entry.key}'): lenientInt(value: entry.value),
};
