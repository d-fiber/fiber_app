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
import 'package:fiber_provider_devtools/src/model/events/rebuild_time_source.dart';
import 'package:fiber_provider_devtools/src/model/ids/consumer_id.dart';
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_kind.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_name.dart';
import 'package:fiber_provider_devtools/src/protocol/json/lenient_json.dart';
import 'package:fiber_provider_devtools/src/protocol/provider_event_kind.dart';

/// A row of the timeline, reported live by the inspected app: a
/// [RebuildEvent] for each build of a `ProviderBuilder`, or a
/// [UselessNotifyEvent] for each `notifyListeners()` that rebuilt nothing.
///
/// ```dart
/// switch (event) {
///   case RebuildEvent(:final label, :final reason):
///     print('$label rebuilt: ${reason.description}');
///   case UselessNotifyEvent(:final origin):
///     print('useless notify from $origin');
/// }
/// ```
sealed class ProviderEvent with Parity {
  /// When the event happened, in local time.
  final DateTime timestamp;

  /// An event that happened at [timestamp].
  const ProviderEvent(this.timestamp);

  /// The texts the timeline search looks into, besides the notifier label
  /// that only the stats know.
  List<String> get searchableTexts;

  /// Whether the event is the first build of a builder, which the timeline
  /// can hide.
  bool get isFirstBuild => false;

  @override
  void props(ParityProps props) => props..value(name: 'timestamp', value: timestamp);

  /// The event of kind [kind] carrying [data], or `null` when [kind] is not
  /// a `provider` event ([ProviderEventKind]) or [data] is missing.
  ///
  /// [timestamp] is when the VM posted the event (`Event.timestamp`); the
  /// current time stands in when it is missing.
  static ProviderEvent? fromExtensionEvent({
    required String? kind,
    required Map<String, Object?>? data,
    DateTime? timestamp,
  }) {
    if (data == null) return null;
    final postedAt = timestamp ?? DateTime.now();
    return switch (ProviderEventKind.parse(kind)) {
      ProviderEventKind.rebuild => RebuildEvent.fromJson(json: data, timestamp: postedAt),
      ProviderEventKind.uselessNotify => UselessNotifyEvent.fromJson(json: data, timestamp: postedAt),
      null => null,
    };
  }
}

/// A build of a `ProviderBuilder`, with why it happened.
final class RebuildEvent extends ProviderEvent {
  /// The id of the builder, the same as `ConsumerInfo.id` in the stats.
  final ConsumerId consumerId;

  /// The `debugLabel` of the builder, `?` when the runtime sent none.
  final String label;

  /// Why the builder was built.
  final RebuildReasonKind reason;

  /// The reason name as sent by the runtime, or `null` when it sent none.
  ///
  /// It only differs from `reason.name` when [reason] is
  /// [RebuildReasonKind.unknown]; [reasonLabel] then shows it.
  final RebuildReasonName? reasonName;

  /// The changes of the selected value, such as `select[1] false → true`.
  ///
  /// The runtime caps this list; [totalChanges] counts all of them.
  final List<String> changes;

  /// How many changes the selected value had, listed or not.
  final int totalChanges;

  /// The method that made the last notify, such as
  /// `CartVM.toggle (cart_vm.dart:42:5)`, or `null` when unknown.
  final String? origin;

  /// How many notifies happened since the previous build.
  final int notifies;

  /// Extra information from the runtime, or `null`.
  final String? detail;

  /// The full sentence explaining this build.
  final String message;

  /// The id of the notifier the builder listens to.
  ///
  /// It is `null` with older runtimes; `ProviderController.notifierIdOf`
  /// then finds it through the stats.
  final NotifierId? notifierId;

  /// Where [timestamp] comes from.
  final RebuildTimeSource timeSource;

  /// A build of the builder [consumerId] for [reason].
  const RebuildEvent({
    required DateTime timestamp,
    required this.consumerId,
    required this.label,
    required this.reason,
    this.reasonName,
    this.changes = const [],
    this.totalChanges = 0,
    this.origin,
    this.notifies = 0,
    this.detail,
    this.message = '',
    this.notifierId,
    this.timeSource = RebuildTimeSource.vmEvent,
  }) : super(timestamp);

  /// The build described by [json], reported at [timestamp].
  ///
  /// The exact build time wins when the app sends it, and the current time
  /// stands in when neither is known.
  factory RebuildEvent.fromJson({required Map<String, Object?> json, DateTime? timestamp}) {
    final reasonName = lenientString(json['reason']);
    final changes = lenientStrings(json['changes']);
    final buildMicros = lenientIntOrNull(json['timestamp']);
    return RebuildEvent(
      timestamp: buildMicros == null ? timestamp ?? DateTime.now() : DateTime.fromMicrosecondsSinceEpoch(buildMicros),
      timeSource: buildMicros == null ? RebuildTimeSource.vmEvent : RebuildTimeSource.build,
      notifierId: NotifierId.parse(json['notifierId']),
      consumerId: ConsumerId(lenientInt(value: json['consumerId'])),
      label: lenientString(json['label']) ?? '?',
      reason: RebuildReasonKind.parse(reasonName),
      reasonName: reasonName == null ? null : RebuildReasonName(reasonName),
      changes: changes,
      totalChanges: lenientInt(value: json['totalChanges'], fallback: changes.length),
      origin: lenientString(json['origin']),
      notifies: lenientInt(value: json['notifies']),
      detail: lenientString(json['detail']),
      message: lenientString(json['message']) ?? '',
    );
  }

  /// The name to display for [reason]: the name sent by the runtime when
  /// this extension does not know the reason.
  ///
  /// ```dart
  /// RebuildEvent.fromJson({'reason': 'teleported'}).reasonLabel; // 'teleported'
  /// ```
  String get reasonLabel => reason == RebuildReasonKind.unknown ? (reasonName?.value ?? reason.name) : reason.name;

  /// How many changes [changes] leaves out, 0 or more.
  int get hiddenChanges => totalChanges > changes.length ? totalChanges - changes.length : 0;

  @override
  List<String> get searchableTexts => [label, message, origin ?? '', reason.name];

  @override
  bool get isFirstBuild => reason == RebuildReasonKind.firstBuild;

  @override
  void props(ParityProps props) {
    super.props(props);
    props
      ..value(name: 'consumerId', value: consumerId)
      ..value(name: 'label', value: label)
      ..value(name: 'reason', value: reason)
      ..value(name: 'reasonName', value: reasonName)
      ..value(name: 'changes', value: changes)
      ..value(name: 'totalChanges', value: totalChanges)
      ..value(name: 'origin', value: origin)
      ..value(name: 'notifies', value: notifies)
      ..value(name: 'detail', value: detail)
      ..value(name: 'message', value: message)
      ..value(name: 'notifierId', value: notifierId)
      ..value(name: 'timeSource', value: timeSource);
  }
}

/// A `notifyListeners()` after which no `ProviderBuilder` rebuilt.
///
/// Such a notify costs a `select` evaluation in every listener for nothing,
/// so the timeline shows it in red with the place it came from.
final class UselessNotifyEvent extends ProviderEvent {
  /// The id of the notifier, the same as `NotifierInfo.id` in the stats.
  final NotifierId notifierId;

  /// The runtime type of the notifier, such as `CounterVM`.
  final String notifierType;

  /// The method that called `notifyListeners()`, `<unknown>` when the
  /// runtime could not tell.
  final String origin;

  /// How many useless notifies came from [origin] so far, this one included.
  final int count;

  /// A useless notify of [notifierType] number [notifierId] from [origin].
  const UselessNotifyEvent({
    required DateTime timestamp,
    required this.notifierId,
    required this.notifierType,
    required this.origin,
    required this.count,
  }) : super(timestamp);

  /// The useless notify described by [json], dated [timestamp] or now.
  factory UselessNotifyEvent.fromJson({required Map<String, Object?> json, DateTime? timestamp}) {
    return UselessNotifyEvent(
      timestamp: timestamp ?? DateTime.now(),
      notifierId: NotifierId(lenientInt(value: json['notifierId'])),
      notifierType: lenientString(json['notifierType']) ?? '?',
      origin: lenientString(json['origin']) ?? '<unknown>',
      count: lenientInt(value: json['count'], fallback: 1),
    );
  }

  /// The name of the notifier as the tables show it, such as `CounterVM#4`.
  String get notifierLabel => '$notifierType#${notifierId.value}';

  @override
  List<String> get searchableTexts => [notifierLabel, origin, 'useless'];

  @override
  void props(ParityProps props) {
    super.props(props);
    props
      ..value(name: 'notifierId', value: notifierId)
      ..value(name: 'notifierType', value: notifierType)
      ..value(name: 'origin', value: origin)
      ..value(name: 'count', value: count);
  }
}
