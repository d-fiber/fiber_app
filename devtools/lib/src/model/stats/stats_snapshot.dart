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

import 'package:fiber_parity/parity.dart';
import 'package:fiber_provider_devtools/src/model/ids/consumer_id.dart';
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';
import 'package:fiber_provider_devtools/src/model/stats/consumer_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/notifier_info.dart';
import 'package:fiber_provider_devtools/src/protocol/json/lenient_json.dart';

/// The rebuild stats of the whole app at one moment.
///
/// The tables and the graph are drawn from it, and the timeline uses it to
/// name the notifier of a rebuild when the event does not carry it.
///
/// ```dart
/// final stats = await service.fetchStats();
/// stats.notifier(stats.consumer(const ConsumerId(3))?.notifierId)?.label;
/// // 'CartVM#2'
/// ```
final class StatsSnapshot with Parity {
  /// The stats of an app that tracks nothing.
  static const empty = StatsSnapshot(isTracking: false);

  /// Whether the tracking of the runtime is on.
  final bool isTracking;

  /// The builders seen since the last reset, disposed ones included.
  final List<ConsumerInfo> consumers;

  /// The notifiers read by the [consumers].
  final List<NotifierInfo> notifiers;

  /// The advice computed by the runtime for the whole app.
  final List<String> hints;

  /// The stats of [consumers] and [notifiers], tracked when [isTracking].
  const StatsSnapshot({
    required this.isTracking,
    this.consumers = const [],
    this.notifiers = const [],
    this.hints = const [],
  });

  /// The stats described by [json]; elements that are not objects are
  /// skipped.
  factory StatsSnapshot.fromJson(Map<String, Object?> json) {
    return StatsSnapshot(
      isTracking: json['enabled'] == true,
      consumers: [
        for (final consumer in lenientObjects(json['consumers']))
          ConsumerInfo.fromJson(consumer),
      ],
      notifiers: [
        for (final notifier in lenientObjects(json['notifiers']))
          NotifierInfo.fromJson(notifier),
      ],
      hints: lenientStrings(json['hints']),
    );
  }

  /// The useless notifies of all the [notifiers].
  int get uselessNotifies =>
      notifiers.fold(0, (sum, notifier) => sum + notifier.uselessNotifies);

  /// The builds of all the [consumers].
  int get builds => consumers.fold(0, (sum, consumer) => sum + consumer.builds);

  /// These stats with the tracking turned on when [isTracking], off
  /// otherwise.
  StatsSnapshot withTracking(bool isTracking) => StatsSnapshot(
    isTracking: isTracking,
    consumers: consumers,
    notifiers: notifiers,
    hints: hints,
  );

  /// These stats with every counter cleared, as `ext.provider.reset` leaves
  /// them: the tracking stays as it was.
  StatsSnapshot cleared() => StatsSnapshot(isTracking: isTracking);

  /// The builder whose id is [id], or `null` when it is not in these stats.
  ConsumerInfo? consumer(ConsumerId id) {
    for (final consumer in consumers) {
      if (consumer.id == id) return consumer;
    }
    return null;
  }

  /// The notifier whose id is [id], or `null` when [id] is `null` or not in
  /// these stats.
  NotifierInfo? notifier(NotifierId? id) {
    if (id == null) return null;
    for (final notifier in notifiers) {
      if (notifier.id == id) return notifier;
    }
    return null;
  }

  /// The builders that listen to the notifier [notifierId].
  List<ConsumerInfo> consumersOf(NotifierId notifierId) => [
    for (final consumer in consumers)
      if (consumer.notifierId == notifierId) consumer,
  ];

  @override
  void props(ParityProps props) => props
    ..value('isTracking', isTracking)
    ..value('consumers', consumers)
    ..value('notifiers', notifiers)
    ..value('hints', hints);
}
