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
import 'package:fiber_provider_devtools/src/model/overlay/overlay_status.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:flutter/foundation.dart';

/// Everything the extension needs from the connected app.
///
/// It is the only dependency of the controller and the widgets, so they run
/// the same against a real app and against recorded data.
/// `VmProviderService` talks to the app DevTools inspects;
/// `FakeProviderService` answers from memory for the tests and the demo
/// mode.
///
/// The requests throw a `ProviderUnavailable` when the app cannot
/// answer, except [fetchExplainRebuilds] and [setExplainRebuilds], which
/// return `null`.
///
/// ```dart
/// final service = VmProviderService(serviceManager);
/// final stats = await service.fetchStats();
/// ```
abstract interface class ProviderService {
  /// Whether an app is connected.
  ValueListenable<bool> get isConnected;

  /// The `provider:*` events posted by the app, as a broadcast stream.
  Stream<ProviderEvent> get events;

  /// The current stats, from `ext.provider.stats`.
  Future<StatsSnapshot> fetchStats();

  /// Clears the counters of the app with `ext.provider.reset`.
  Future<void> resetStats();

  /// Turns the tracking on when [isEnabled], off otherwise, with
  /// `ext.provider.setEnabled`, and returns the new state.
  Future<bool> setTracking(bool isEnabled);

  /// The state of the on-device rebuild overlay, from
  /// `ext.provider.overlay`.
  Future<OverlayStatus> fetchOverlay();

  /// Shows the on-device rebuild overlay when [isShown], hides it
  /// otherwise, with `ext.provider.overlay`, and returns its new state.
  Future<OverlayStatus> setOverlay(bool isShown);

  /// The value of `ProviderDebug.isExplainingRebuilds`, or `null` when the
  /// connected app cannot read it.
  Future<bool?> fetchExplainRebuilds();

  /// Writes [isEnabled] into `ProviderDebug.isExplainingRebuilds` and returns the
  /// new value, or `null` when the connected app cannot write it, the same
  /// way as [fetchExplainRebuilds].
  Future<bool?> setExplainRebuilds(bool isEnabled);

  /// Releases the listeners and closes [events].
  void dispose();
}
