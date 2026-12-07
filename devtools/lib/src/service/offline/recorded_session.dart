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

import 'package:fiber_provider_devtools/src/model/overlay/overlay_status.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:fiber_provider_devtools/src/protocol/json/extension_result.dart';
import 'package:fiber_provider_devtools/src/protocol/json/lenient_json.dart';
import 'package:fiber_provider_devtools/src/service/offline/recorded_event.dart';

/// A session recorded from a real app: the answers of the service extensions
/// at its end and the events posted during it.
///
/// The file `assets/recorded/session.json` holds one, written by
/// `test/contract/contract_test.dart` from a real app. The tests and the demo
/// mode replay it through a `FakeProviderService`, so they show real data.
///
/// ```dart
/// final session = RecordedSession.decode(
///   await rootBundle.loadString('assets/recorded/session.json'),
/// );
/// final service = FakeProviderService.fromSession(session);
/// ```
final class RecordedSession {
  /// The answer of `ext.provider.stats` at the end of the session.
  final StatsSnapshot stats;

  /// The answer of `ext.provider.overlay` at the end of the session.
  final OverlayStatus overlay;

  /// The events posted during the session, oldest first.
  final List<RecordedEvent> events;

  /// A session ending with [stats] and [overlay], during which [events] were
  /// posted.
  const RecordedSession({
    required this.stats,
    required this.overlay,
    required this.events,
  });

  /// The session described by [json] (`stats`, `overlay`, `events`).
  factory RecordedSession.fromJson(Map<String, Object?> json) {
    return RecordedSession(
      stats: StatsSnapshot.fromJson(decodeExtensionResult(json['stats'])),
      overlay: OverlayStatus.fromJson(decodeExtensionResult(json['overlay'])),
      events: [
        for (final event in lenientObjects(json['events']))
          RecordedEvent.fromJson(event),
      ],
    );
  }

  /// The session written as JSON text in [source].
  factory RecordedSession.decode(String source) =>
      RecordedSession.fromJson(decodeExtensionResult(source));
}
