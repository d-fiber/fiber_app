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
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';
import 'package:fiber_provider_devtools/src/model/stats/useless_site.dart';
import 'package:fiber_provider_devtools/src/protocol/json/lenient_json.dart';

/// The stats of one notifier read by `ProviderBuilder`s.
final class NotifierInfo with Parity {
  /// The id the runtime gave this notifier.
  final NotifierId id;

  /// The runtime type of the notifier, such as `CartVM`.
  final String type;

  /// How many times the notifier notified its listeners.
  final int notifies;

  /// How many of the [notifies] rebuilt no `ProviderBuilder`.
  final int uselessNotifies;

  /// How many mounted builders listen to this notifier.
  final int consumers;

  /// The places that made the [uselessNotifies].
  final List<UselessSite> uselessSites;

  /// The stats of the notifier [id] of runtime type [type].
  const NotifierInfo({
    required this.id,
    required this.type,
    this.notifies = 0,
    this.uselessNotifies = 0,
    this.consumers = 0,
    this.uselessSites = const [],
  });

  /// The stats described by [json].
  factory NotifierInfo.fromJson(Map<String, Object?> json) {
    return NotifierInfo(
      id: NotifierId(lenientInt(value: json['id'])),
      type: lenientString(json['type']) ?? '?',
      notifies: lenientInt(value: json['notifies']),
      uselessNotifies: lenientInt(value: json['uselessNotifies']),
      consumers: lenientInt(value: json['consumers']),
      uselessSites: [for (final site in lenientObjects(json['uselessSites'])) UselessSite.fromJson(site)],
    );
  }

  /// The name shown in the tables and filters, such as `CartVM#2`.
  String get label => '$type#${id.value}';

  /// The share of the [notifies] that were useless, from 0 to 1.
  double get uselessRate => notifies == 0 ? 0 : uselessNotifies / notifies;

  @override
  void props(ParityProps props) => props
    ..value(name: 'id', value: id)
    ..value(name: 'type', value: type)
    ..value(name: 'notifies', value: notifies)
    ..value(name: 'uselessNotifies', value: uselessNotifies)
    ..value(name: 'consumers', value: consumers)
    ..value(name: 'uselessSites', value: uselessSites);
}
