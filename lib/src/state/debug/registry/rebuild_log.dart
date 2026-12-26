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

import 'package:fiber_app/src/state/debug/control/debug_protocol.dart';
import 'package:fiber_app/src/state/debug/control/debug_settings.dart';
import 'package:fiber_app/src/state/debug/stats/rebuild_explanation.dart';
import 'package:fiber_app/src/state/debug/stats/rebuild_reason.dart';
import 'package:fiber_app/src/state/debug/support/debug_listeners.dart';
import 'package:fiber_app/src/state/debug/support/provider_log_tag.dart';
import 'package:fiber_log/write.dart' show log;
import 'package:flutter/foundation.dart';

/// The most recent rebuild explanations, and the ones who receive each new
/// explanation. Used in debug mode only.
@internal
final class RebuildLog {
  /// The most explanations [entries] keeps.
  static const _maxEntries = 500;

  /// The most recent explanations, oldest first, see
  /// `ProviderDebug.rebuildLog`.
  final List<RebuildExplanation> entries = [];

  /// The functions called with each explanation, see
  /// `debugAddRebuildListener`.
  final DebugListeners<void Function(RebuildExplanation explanation)> listeners = DebugListeners();

  /// Keeps [explanation], gives it to the [listeners] and the DevTools
  /// event stream, and prints it when `ProviderDebug.isExplainingRebuilds` asks
  /// for it.
  void publish(RebuildExplanation explanation) {
    entries.add(explanation);
    if (entries.length > _maxEntries) {
      entries.removeRange(0, entries.length - _maxEntries);
    }
    listeners.notify((listener) => listener(explanation));
    postProviderEvent(eventKind: providerRebuildEvent, eventData: explanation.toJson());
    if (isDebugExplainingRebuilds && (explanation.reason != RebuildReason.firstBuild || isDebugExplainingFirstBuilds)) {
      log.debug(message: 'provider: $explanation', tag: providerLogTag);
    }
  }

  /// Forgets the kept explanations. The [listeners] stay.
  void clear() => entries.clear();
}
