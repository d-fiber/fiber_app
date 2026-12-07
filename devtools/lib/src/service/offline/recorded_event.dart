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
import 'package:fiber_provider_devtools/src/protocol/json/extension_result.dart';
import 'package:fiber_provider_devtools/src/protocol/json/lenient_json.dart';

/// One event of a recorded session, kept exactly as the app posted it.
///
/// [toEvent] reads it like a live event and dates it from the replay, so the
/// demo mode shows a timeline that looks live.
final class RecordedEvent {
  /// The event kind as posted, such as `provider:rebuild`.
  final String kind;

  /// The JSON payload posted by the runtime.
  final Map<String, Object?> data;

  /// The time between the start of the session and this event.
  final Duration offset;

  /// An event of [kind] with [data], posted [offset] after the start.
  const RecordedEvent({
    required this.kind,
    required this.data,
    this.offset = Duration.zero,
  });

  /// The event described by [json] (`kind`, `data`, `offsetMs`).
  factory RecordedEvent.fromJson(Map<String, Object?> json) => RecordedEvent(
    kind: '${json['kind']}',
    data: decodeExtensionResult(json['data']),
    offset: Duration(milliseconds: lenientInt(value: json['offsetMs'])),
  );

  /// The event as if the app posted it at [start] plus [offset], or `null`
  /// when [kind] is not a `provider` event.
  ProviderEvent? toEvent(DateTime start) {
    final at = start.add(offset);
    return ProviderEvent.fromExtensionEvent(
      kind: kind,
      data: data.containsKey('timestamp')
          ? {...data, 'timestamp': at.microsecondsSinceEpoch}
          : data,
      timestamp: at,
    );
  }
}
