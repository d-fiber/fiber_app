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

import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';

/// Finds the notifier of a timeline event, using the stats when the event
/// does not carry it.
///
/// ```dart
/// final resolver = EventNotifierResolver(stats);
/// resolver.notifierIdOf(event); // 2
/// resolver.notifierLabelOf(event); // 'CartVM#2'
/// ```
final class EventNotifierResolver {
  /// The last stats of the app, or `null` before any.
  final StatsSnapshot? stats;

  /// A resolver reading [stats], which is `null` before the first answer.
  const EventNotifierResolver(this.stats);

  /// The id of the notifier of [event], or `null` when unknown.
  ///
  /// Newer runtimes send it in the event. For a rebuild event from an older
  /// runtime, it is found through the builder in [stats].
  NotifierId? notifierIdOf(ProviderEvent event) => switch (event) {
    UselessNotifyEvent(:final notifierId) => notifierId,
    RebuildEvent(:final notifierId?) => notifierId,
    RebuildEvent(:final consumerId) => stats?.consumer(consumerId)?.notifierId,
  };

  /// The label of the notifier of [event] in [stats], or an empty string
  /// when unknown.
  String notifierLabelOf(ProviderEvent event) =>
      stats?.notifier(notifierIdOf(event))?.label ?? '';
}
