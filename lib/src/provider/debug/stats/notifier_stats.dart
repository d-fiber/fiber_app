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

import 'package:fiber_app/src/provider/debug/stats/debug_notifier_id.dart';
import 'package:fiber_app/src/provider/debug/stats/useless_notify_site.dart';
import 'package:flutter/foundation.dart';

/// The debug stats of one notifier listened to by a tracked
/// `ProviderBuilder`.
@immutable
final class NotifierStats {
  /// The number given to the notifier by the tracking, from 1.
  final DebugNotifierId id;

  /// The runtime type of the notifier.
  final String type;

  /// The number of `notifyListeners()` calls observed.
  final int notifies;

  /// The notifies after which no `ProviderBuilder` rebuilt.
  final int uselessNotifies;

  /// The number of mounted consumers listening to it.
  final int consumers;

  /// The useless notifies grouped by calling method, most frequent first.
  final List<UselessNotifySite> uselessSites;

  /// The stats of the notifier number [id].
  const NotifierStats({
    required this.id,
    required this.type,
    required this.notifies,
    required this.uselessNotifies,
    required this.consumers,
    required this.uselessSites,
  });

  /// `Type#id`.
  String get label => '$type#$id';

  /// These stats as a JSON-compatible map, for DevTools.
  Map<String, Object?> toJson() => {
    'id': id,
    'type': type,
    'notifies': notifies,
    'uselessNotifies': uselessNotifies,
    'consumers': consumers,
    'uselessSites': [for (final site in uselessSites) site.toJson()],
  };
}
